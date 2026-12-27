// Cornerstone: the shared base of The Ashes of Lordaeron, Children of the Sun and the mods that follow them.
// The SQL and the client patch are the base itself. This file does two things only: it writes the version into the log, and it
// shows Acherus. The shared map has the fortress taken out of the sky over Light's Hope, so that a mod can decide when it hangs
// there; without such a mod it hangs there for everybody, as it always did.
//
// A mod asks for a delay with rows in campaign_core_option: name 'acherus_waits_for_quest', value the number of a quest. Acherus
// then waits for a player until he has finished one of those quests. Death Knights always see it.
#include "DatabaseEnv.h"
#include "Log.h"
#include "Map.h"
#include "ObjectGuid.h"
#include "Opcodes.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "StringConvert.h"
#include "UpdateData.h"
#include "UpdateMask.h"
#include "WorldPacket.h"
#include <cmath>
#include <vector>
namespace
{
constexpr uint32 Needed = 10000;                            // the rows this code was made with (1.0.0)
constexpr uint32 Acherus = 9690000, AcherusLook = 9706;     // gameobject_template of the core, GameObjectDisplayInfo of the patch
constexpr float X = 2460.4f, Y = -5593.6f, Z = 352.45f, Facing = 0.5934f;
constexpr float Sight = 2400.0f, Lost = 2500.0f;            // more than the client draws, so it never pops up
constexpr ObjectGuid::LowType Counter = 0x00F5E1C0;
std::vector<uint32> waits;

struct Seen : DataMap::Base { uint32 timer = 0; bool there = false; };
Seen* Of(Player* p) { return p->CustomData.GetDefault<Seen>("cornerstone"); }
ObjectGuid Guid() { return ObjectGuid(HighGuid::GameObject, Acherus, Counter); }

// The fortress is not spawned. One client at a time is told about it, because no spawn is seen from half a zone away.
void Show(Player* p)
{
    ByteBuffer block(200);
    block << uint8(UPDATETYPE_CREATE_OBJECT) << Guid().WriteAsPacked() << uint8(TYPEID_GAMEOBJECT);
    block << uint16(UPDATEFLAG_LOWGUID | UPDATEFLAG_STATIONARY_POSITION | UPDATEFLAG_ROTATION);
    block << X << Y << Z << Facing << uint32(Counter);
    int64 const turn = int64(int32(std::sin(Facing / 2) * (1 << 20)) * (std::cos(Facing / 2) >= 0 ? 1 : -1));
    block << int64(turn & ((1 << 21) - 1));
    UpdateMask mask;
    mask.SetCount(GAMEOBJECT_END);
    ByteBuffer values(64);
    auto set = [&](uint32 field, auto value) { mask.SetBit(field); values << value; };   // in the order of the fields
    uint64 const raw = Guid().GetRawValue();
    set(OBJECT_FIELD_GUID, uint32(raw & 0xFFFFFFFF));
    set(OBJECT_FIELD_GUID + 1, uint32(raw >> 32));
    set(OBJECT_FIELD_TYPE, uint32(TYPEMASK_OBJECT | TYPEMASK_GAMEOBJECT));
    set(OBJECT_FIELD_ENTRY, uint32(Acherus));
    set(OBJECT_FIELD_SCALE_X, float(1.0f));
    set(GAMEOBJECT_DISPLAYID, uint32(AcherusLook));
    set(GAMEOBJECT_FLAGS, uint32(GO_FLAG_NOT_SELECTABLE | GO_FLAG_NODESPAWN));
    set(GAMEOBJECT_PARENTROTATION + 3, float(1.0f));
    set(GAMEOBJECT_DYNAMIC, uint32(0));
    set(GAMEOBJECT_LEVEL, uint32(0));
    set(GAMEOBJECT_BYTES_1, uint32(GO_STATE_READY) | (uint32(GAMEOBJECT_TYPE_GENERIC) << 8) | (100u << 24));
    block << uint8(mask.GetBlockCount());
    mask.AppendToPacket(&block);
    block.append(values);
    UpdateData update;
    update.AddUpdateBlock(block);
    WorldPacket packet;
    if (update.BuildPacket(packet))
        p->SendDirectMessage(&packet);
}
void Hide(Player* p)
{
    WorldPacket data(SMSG_DESTROY_OBJECT, 8 + 1);
    data << Guid() << uint8(0);
    p->SendDirectMessage(&data);
}
bool Wanted(Player* p, bool there)
{
    if (p->GetMapId() != 0 || std::hypot(p->GetPositionX() - X, p->GetPositionY() - Y) > (there ? Lost : Sight))
        return false;
    if (waits.empty() || p->getClass() == CLASS_DEATH_KNIGHT)
        return true;
    for (uint32 quest : waits)
        if (p->GetQuestRewardStatus(quest))
            return true;
    return false;
}

class cornerstone_player final : public PlayerScript
{
public:
    cornerstone_player() : PlayerScript("cornerstone_player", { PLAYERHOOK_ON_SEND_INITIAL_PACKETS_BEFORE_ADD_TO_MAP, PLAYERHOOK_ON_UPDATE }) { }
    void OnPlayerSendInitialPacketsBeforeAddToMap(Player* p, WorldPacket& /*data*/) override   // a client forgets its objects with the map it leaves
    {
        Seen* s = Of(p);
        s->there = false;
        s->timer = 1000;
    }
    void OnPlayerUpdate(Player* p, uint32 diff) override
    {
        if (!p->IsInWorld())
            return;
        Seen* s = Of(p);
        if (s->timer > diff)
        {
            s->timer -= diff;
            return;
        }
        s->timer = 1000;
        bool const want = Wanted(p, s->there);
        if (want == s->there)
            return;
        if (want)
            Show(p);
        else
            Hide(p);
        s->there = want;
    }
};

class cornerstone_world final : public WorldScript
{
public:
    cornerstone_world() : WorldScript("cornerstone_world", { WORLDHOOK_ON_STARTUP }) { }
    void OnStartup() override
    {
        // Looked up first: a query on a table that does not exist ends the server.
        QueryResult there = WorldDatabase.Query("SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME IN ('campaign_core', 'campaign_core_option')");
        QueryResult r = there && there->Fetch()[0].Get<uint64>() == 2 ? WorldDatabase.Query("SELECT version, number FROM campaign_core") : nullptr;
        if (!r)
        {
            LOG_ERROR("module", "Cornerstone: its tables are missing or empty. The module's SQL has not run.");
            return;
        }
        uint32 const number = r->Fetch()[1].Get<uint32>();
        LOG_INFO("module", "Cornerstone {} (the players need the patch-X.MPQ of the same release)", r->Fetch()[0].Get<std::string>());
        if (number < Needed)
            LOG_ERROR("module", "Cornerstone: the database is older than the module. Let the updater run its SQL.");
        if (QueryResult o = WorldDatabase.Query("SELECT value FROM campaign_core_option WHERE name = 'acherus_waits_for_quest'"))
            do
            {
                if (Optional<uint32> quest = Acore::StringTo<uint32>(o->Fetch()[0].Get<std::string>()))
                    waits.push_back(*quest);
            } while (o->NextRow());
    }
};
}
void AddSC_cornerstone()
{
    new cornerstone_player();
    new cornerstone_world();
}

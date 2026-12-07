--ゴゴゴゴーレム
--Gogogo Golem
local s,id=GetID()
function s.initial_effect(c)
	--battle indes
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e1:SetRange(LOCATION_MZONE)
	e1:SetCode(EFFECT_INDESTRUCTABLE_COUNT)
	e1:SetCountLimit(1)
	e1:SetValue(s.valcon)
	c:RegisterEffect(e1)
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(id,1))
	e2:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e2:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	e2:SetCode(EVENT_CHANGE_POS)
	e2:SetCountLimit(1)
	e2:SetCondition(s.deckspcon)
	e2:SetCost(Cost.SelfTribute)
	e2:SetOperation(s.deckspop)
	c:RegisterEffect(e2)
end
s.listed_names={910000675}
function s.valcon(e,re,r,rp)
	return (r&REASON_BATTLE)~=0 and e:GetHandler():IsDefensePos()
end
function s.deckspcon(e,tp,eg,ep,ev,re,r,rp)
local c=e:GetHandler()
return c:IsPosition(POS_FACEUP_ATTACK) and c:IsPreviousPosition(POS_DEFENSE)
end
function s.deckspop(e,tp,eg,ep,ev,re,r,rp)
local g=Duel.CreateToken(tp,910000675)
Duel.SpecialSummonStep(g,0,tp,tp,false,false,POS_FACEUP)
Duel.SpecialSummonComplete()
end

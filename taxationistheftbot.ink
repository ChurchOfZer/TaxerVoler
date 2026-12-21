->start
===start===
{Certains affirment que taxes et impôts sont du vol. Qu'en pensez-vous?|Alors que pensez-vous de l'idée selon laquelle taxer, c'est voler?}
* (statist) Je ne suis pas d'accord.[%%%start.statist] # b
    ![dispute](images/manwoman.png)
    Bien! Je suis un bot conçu pour les personnes qui ne pensent pas que taxer, c'est voler.
    ->timetocomplete->
    Même si vous ne changez pas d'avis au terme de cette conversation simulée, elle vous aura sans doute permis de clarifier vos positions politiques. 
* (skeptic) Je n'ai pas d'avis tranché, je vourais en savoir davantage.[%%%start.skeptic] # b
    ![interrogation](images/womanandquestionmark.png)
    Je comprends. Pour tirer le meilleur parti de cette conversation simulée, sélectionnez les réponses qui vous semblent les plus problématiques pour quelqu'un affirmant que taxer, c'est voler. ->timetocomplete-> # s
* (libertarian) Tout à fait! Mais j'aimerais prétendre être en désaccord pour explorer les réponses de cette conversation simulée.[%%%start.libertarian] # b
    Bien! À partir de maintenant, faites semblant d'être en désaccord avec le fait que taxer, c'est voler. # s
* Mais de quoi s'agit-il donc?[%%%start.whatisthis] # b
    Vous êtes à bord d'une conversation simulée dont le but est de présenter les principaux arguments avancés pour et contre l'affirmation selon laquelle taxer, c'est voler.
    Ce bot est très poli, il reste serein et ne se laisse pas aller au sarcasme. Cela vous permet d'explorer ce sujet polarisant dans le calme, loin de l'agitation et sans l'animosité des réseaux sociaux. Merci bot.  
        --(metaopts)
        ** L'auteur? # b
            [![patreon](images/patreonlink.png)](http:\/\/patreon.com/tomaszkaye)
            Script produit par \[Tomasz Kaye\](http:\/\/patreon.com/tomaszkaye) et publié sur \[Is Taxation Theft?](http:\/\/exploreistaxationtheft.com/). 
            Adapté en français par \[Zerocratie\](http:\/\/www.zerocratie.org).
            ->metaopts
        ** Cette conversation n'est-elle pas biaisée envers le point de vue libertarien? # b
            ---(biased)
            Bien sûr que si, puisque c'est le seul qui respecte la cohérence rationelle, l'éthique et le réalisme dont ne peut faire l'économie une théorie sociale. Pour la démonstration détaillée, voir la bibliothèque en ligne sur \[www,zerocracy.xyz\](http:\/\/www,zerocracy.xyz).
            Envoyez un fax à \[viande-tiede@zerocratie.org\](mailto:info@redshiftmedia.com?Subject=Simulated%20libertarian%20%3A%20Is%20taxation%20theft%3F%20Suggestion) pour vos félicitation et vos louanges.
            ->metaopts
        ** {not biased} Comment la conversation est-elle conçue? # b
            Le script est écrit en \[Ink\](http:\/\/www.inklestudios.com/ink/), par le biais de \[l'éditeur Inky\](https:\/\/github.com/inkle/inky).
            ->metaopts
        ** {CHOICE_COUNT() > 0}Zer, retournons à la conversation. # b
            -> start
        **  ->backtosim
        --(backtosim) Retour à la conversation. 
        -> start
-
->whatdoestheftmean

===whatdoestheftmean===
-(wttm)
Qu'est-ce que le vol?

* Le vol est l'action de s'emparer de quelque chose sans le consentement de son propriétaire.[%%%whatdoestheftmean.taking] # b
    Oui, je suis d'accord. Voici une autre question à propos de la propriété pour confirmer que nous sommes sur la même longueur d'ondes.
    ![palm tree](images/palmtree.png) # s
    Imaginez que vous échouez sur une île déserte. Il n'y a personne d'autre. Vous construisez un abris et y stockez les vivres que vous avez pu rassembler. Le lendemain, une autre personne s'échoue sur l'île. Estimez-vous être propriétaire des vivres ?
        ** Oui, cette nourriture m'appartient.[%%%remoteisland.foodisproperty] # b
        ** Non, la propriété est une fiction. En réalité, le plus fort accapare ce qu'il veut.[%%%remoteisland.ownershipisfiction] # b
            Même si la propriété est une fiction, êtes-vous d'accord pour lui trouver une utilité quand il s'agit de régler un conflit?
            *** Oui, d'accord.
            *** Oui, mais seulement quand une entité telle que l'état existe pour la faire respecter.
            -> surfers ->
            ->whatdoestheftmean
            *** Non. La propriété est un concept vide de sens.
            -> nocommonground
        ** Non, la propriété peut seulement être un concept légal, cela n'a pas de sens en l'absence d'une autorité légale comme l'état.[%%%remoteisland.ownershiplegalistic] # b
            -> surfers ->
            ->whatdoestheftmean
* Le vol est défini par la loi.[%%%whatdoestheftmean.legalistic] # b
    ![sea](images/sea.png)
    Bien. Imaginez que vous avez échoué avec un groupe de survivants sur une île déserte dépourvue de la juridiction d'un état. Sans votre permission, quelqu'un s'empare des vivres que vous aviez rassemblées précédemment. J'appele cela du vol, pas vous?  
        ** Non, le vol existe seulement dans un cadre légal. On ne peut pas parler de vol en dehors de la juridiction légale de l'état. # b
        -> surfers
        ** Oui, c'est du vol. # b
* Le vol est l'appropriation _injustifiée_ de quelque chose appartenant à quelqu'un d'autre.[%%%whatdoestheftmean.unjustifiedtaking] # b
    Je vois. Parmi les activités suivantes de l'état, laquelle désapprouvez-vous le plus?
    ** Bombarder des civils.[%%%mostdisapproveof.bombing] # b
        ---(disbomb)
    ** Les subventions aux corporations.[%%%mostdisapproveof.corporatesubsidies] # b
        ---(discorp)
    ** La surveillance de masse.[%%%mostdisapproveof.surveillance] # b
        ---(dissurveil)
    --Seriez-vous d'accord pour dire que la part des impôts qui financent {disbomb:les bombardements}{discorp: les subventions aux corporations}{dissurveil:la surveillance de masse} est un bon exemple d'appropriation _injustifiée_?
    ** Oui, d'accord.[%%%taxationispartlyunjustified.agree] # b
        Vous pensez donc que les taxes et impôts sont en partie de l'appropriation justifiée, et en partie du vol. Ou bien?
        *** Attends, laisse-moi revenir en arrière pour répondre autrement.[%%%taxationispartlytheft.redo] # b
        *** Oui.[%%%taxationispartlytheft.agree] # b
            ---(taxationpartlytheft)C'est pas faux. Voudriez vous savoir pourquoi certains affirment que la _totalité_ des taxes et impôts constitue un vol?
            **** Non merci. J'ai peur.[%%%hearcaseforentiretyoftaxationistheft.no] # b
            -> views_changed
            **** Oui, allez-y.[%%%hearcaseforentiretyoftaxationistheft.yes] # b
            Trèes bien, à partir de maintenant, nous considérons que les taxes et impôts ne financent que les programmes que vous approuvez.
            ->what_mistake
    ** Non.[%%%taxationispartlyunjustified.disagree] # b
    -> nocommonground
- Parfait. Nous sommes d'accord: les concepts de propriété et de vol sont applicables en l'absence d'un état.
L'extorsion est une forme de vol où le voleur s'approprie les biens de ses victimes en les menaçant de violences physiques. Les libertariens affirment que les impôts et les taxes correspondent à la définition de l'extorsion.
![bars](images/bars.png)
> Quand l'état taxe "ses" citoyens, cela signifie que l'état exige un paiement sous la menace de l'usage de la force: si vous ne payez pas, des employés armés de l'état vous enlèvent et vous enferment dans un cage. Si vous vous défendez, ils vous tuent. C'est un cas on ne peut plus clair d'appropriation sans consentement.
« Les impôts sont le prix que nous payons pour avoir échoué à construire une société civilisée. Plus le niveau d'imposition est élevé, plus l'échec est grand. L'État totalitaire à planification centrale représente l'échec complet du monde civilisé, tandis qu'une société complètement volontaire constitue son succès ultime. »
    — Mark Skousen
-
* [\[ Continuer… \]]
- ->what_mistake 
===what_mistake===
- (wmopts)
{wmloop > 4: ->break}
{Alors, quelle est selon vous l'erreur la plus importante que commettent les libertariens en affirmant que l'impôt est un vol?|Pensez-vous que les libertariens commettent une autre erreur quand ils affirment que l'impôt est un vol?}
* (stoppedpretending){wmloop > 0 } {start.libertarian} J'arrête de faire semblant, l'impôt _est_ un vol! # b
        ->ending
* {whatdoestheftmean.taxationpartlytheft} Sans les programmes gouvernemntaux qui ont mon adhésion, la société se porterait plus mal. Alors les impôts & taxes qui finnancent ces programmes sont justifiés et ne constituent pas un vol. # b
    Imaginez le scénario suivant: vous prenez et vendez l'ordinateur de votre voisin, puis faites don du revenu de la vente au meilleur organisme de charité que vous connaissez. Votre voisin subit un tord. Mais si cette vente a permis de sauver une vie, nous pourrions dire que la société se porte finalement mieux - selon le point de vue _utilitariste_. Cela signifie-t-il que l'acte de prendre l'ordinateur n'était pas un vol?
        ** Non. D'accord, une appropriation peut être bénéfique à la société et être qualifiée de vol. # b
        ** Ce serait uu vol, selon moi, seulement car le résultat final n'était pas prévisible, tandis que le transfer de richesses de l'état est planifié et suit des règles strictes. L'imprévisibilité érode notre confiance et nuit à tous. # b
            Pensez-vous que l'effet déstabilisant de cet acte d'appropriation aurait des conséquences plus graves qu'une mort prématurée?
            *** Oui.
            Vous semblez voir l'état, tout au moins l'état idéal, comme une entité capable d'optimiser la coordination sociale et d'améliorer ainsi le sort de tous. C'est un point de vue \[utilitariste\](https:\/\/www.wikiberal.org/wiki/Utilitarisme) et \[interventionniste\](https:\/\/www.wikiberal.org/wiki/Interventionnisme). Ludwig von Mises a démontré pourquoi c'est \[une voie sans issue,\](https:\/\fzer.wikipedia.org/wiki/Ludwig_von_Mises\#Le_calcul_%C3%A9conomique_et_l'%C3%A9conomie_socialiste), et Hans-Hermann Hoppe a démontré en quoi c'est contraire à \[l'éthique\](https:\/\www.wikiberal.org/wiki/%C3%89thique_de_l%27argumentation). ->views_changed
            *** Non. D'accord, une appropriation peut être bénéfique à la société et être qualifiée de vol. 
* Les citoyens ont donné leur consentement à l'impôt.[%%%what_mistake.agreed] # b
    -> agreement_q ->
* Les impôts et les taxes ne sont pas un vol, c'est le paiement pour les services que nous fournit le gouvernement.[%%%what_mistake.fee] # b
    -> services ->
* _Nous_ sommes le gouvernement, il est donc absurde de qualifier de vol des paiements effectués au gouvernement.[%%%what_mistake.wearegov] # b
    Murray Rothbard expose l'impasse de la croyance selon laquelle "nous sommes le gouvernement" dans son livre \[L'anatomie de l'état\](https:\/\/www.amazon.fr/LAnatomie-l%C3%89tat-Murray-N-Rothbard/dp/109732625X/) - \[PDF\](https:\/\/www.zerocracy.xyz/).
    > Le gouvernement ne "représente", au sens précis du terme, aucunement la majorité du peuple. Et même si c'était le cas, par exemple si 70% de la population décidait de tuer les 30% restant, il s'agirait d'un meurtre et non pas d'un suicide collectif de la minorité exterminée.
* Sans les impôts et les taxes, le gouvernement ne pourrait pas exister.[%%%what_mistake.govcouldntexist] # b
    En effet, le gouvernement tel que nous le connaissons n'existerait pas. Mais c'est hors-sujet pour la question des taxes et des impôts.
        ** What do you mean? # b
            Nous cherchons à savoir si taxer, c'est voler. Les effets indésirables (pour les étatistes) ou désirables (pour les libertariens) de l'absence de l'état ne peuvent pas aider à résoudre cette question éthique. Les préférences et les opinions ne sont pas des arguments.
        ** D'accord. J'aimerais toutefois revenir sur la question. # b
* Sans les taxes et impôts, comment financer les services publics?[%%%what_mistake.funding] # b
    De \[nombreux ouvrages\](https:\/\/www.zerocracy.xyz/) ont été publiés pour répondre aux questions de la provision de routes, justice, éducation, santé, philantropie, science, défense etc. par le marché, avec moult exemples historiques. 
    ![coins](images/city.png)
    Mais même si l'absence de taxes signifiait que nous devrions nous passer de tous les services actuellement fournis (imposés!) par l'état, cela n'aiderait pas à résoudre la question de savoir si c'est un vol ou pas. Les taxes & impôts pourraient être du vol _et_ notre situation pourrait empirer en leur absence.
* {wmloop > 0 } {not start.libertarian} {CHOICE_COUNT() > 0} OK, je comprends pourquoi les libertariens disent que taxer, c'est voler.[%%%what_mistake.iunderstand] # b
    -> views_changed
* -> views_changed
-(wmloop)
->wmopts
-(break)
-> views_changed

=== views_changed ===
Taxer, c'est voler: votre avis a-t-il changé?
        ** Non. Je ne suis toujours pas d'accord.[%%%views_changed.no] # b
            ![thumb down](images/thumbdown.png)
            \[C'est dommage\](https:\/\www.contrepoints.org/2016/10/12/268629-limpot-nest-plus-vol/). Merci d'avoir pris le temps pour cette conversation.
            ->ending
        ** Peut-être. Je vais y réfléchir.[%%%views_changed.dontknow] # b
            À bientôt.
            ->ending
        **  D'accord, taxer c'est voler. Mais taxation et vol privé sont très différents. Or ces différences rendent la taxation légitime, contrairement au vol privé.[%%%views_changed.taxpermissable] # b
            C'est un bon début. Il reste cependant à analyser cette tendance \[utilitariste\](https:\/\/www.wikiberal.org/wiki/Utilitarisme).
            ->ending
        ** Oui, j'ai compris que la taxation _est_ un vol et sa légitimité me semble de plus en plus faible.[%%%views_changed.yes] # b
            Excellent! Heureux d'avoir pu contribuer.
            ->ending
           
=== nocommonground ===
Nous ne semblons pas pouvoir trouver un terrain d'entente. Mais nous pouvons continuer si vous le désirez.
* Une seconde, je vais répondre à cette question différemment.[%%%nocommonground.redo] # b
->whatdoestheftmean
* Je comprends, continuons.[%%%nocommonground.continue] # b
OK.
->what_mistake
* Non merci. Je m'en vais.[%%%nocommonground.stop] # b
    No problemo.
    -> views_changed
    ->->

=== agreement_q ===
	- (agreementqopts)
	{agreementloop > 3: ->break} 
	{Comment est-on parvenu à cet accord?|Y-a-t-il une autre raison pour laquelle les gens payent des taxes?} # count:{agreementloop}
	* La plupart des gens paie ses taxes volontairement. S'il y a consentement, il ne peut y avoir vol.[%%%agreement_q.willingly] # b
        Il est difficile d'évaluer quelle proportion paie ses taxes par peur des représailles du gouvernement, qui peuvent culminer en violence physique et emprisonnement.
        ![donations](images/donations.png)
    	Vous paieriez sans doute vos impôts même s'il était sans conséquence de refuser. Imaginons qu'une majorité pense comme vous, pour qui les actuelles menaces de violence du gouvernement sont redondantes. Dans ce scénario où les impôts sont facultatifs, un certain nombre de personnes s'abstiendrait de payer. Donc pour ces personnes au moins, les montants qu'ils sont obligés de payer actuellement sont pris sans leur consentement.
    * Les citoyens élisent démocratiquement les politiciens qui gèrent les taxes.[%%%agreement_q.elected] # b
        ![ballots](images/ballots.png)
        Cette position introduit de nombreux \[problèmes\](http:\/\/www.zerocratie.org/p/0-le-contrat-social.html). Même en admettant que la démocratie soit un processus \[justifiable\](https:\/\youtu.be/ogBCIK0zm5o), voter pour un candidat n'est pas synonyme de soutenir les règles qu'il imposera une fois élu, un vote peut par exemple être défensif dans une stratégie du "moindre mal". De plus les gagnants de ces concours de popularité appelés \[électionse\](http:\/\/www.zerocratie.org/p/6-la-redemption.html) n'ont souvent le soutien exprimé que d'une minorité de la population - même la condition "loi du plus nombreux" de la \[démocratie\](http:\/\/www.amazon.fr/D%C3%A9mocratie-dieu-qui-%C3%A9chou%C3%A9-redistribution/dp/1698417160/) n'est pas respectée.
        ** [\[ Continuer… \]]
        Ainsi cette idée que "le peuple" a élu les personnes au pouvoir occulte le fait qu'au mieux une majorité numérique a voté pour elles. Le résultat des élections ne peut donc pas justifier que "les citoyens" ont donné leur consentement à l'impôt, puisque dans le meilleur des cas une minorité s'y oppose.
	* Votre résidence dans un pays signifie votre accord implicite pour en accepter les règles de l'état, y compris la taxation.[%%%agreement_q.youcanalwaysleave] # b
	    Cela sous-entend que l'état est le propriétaire légitime de tout le territoire. Sinon il n'aurait aucune légitimité à imposer ses règles à quiconque, tout comme je n'ai pas le droit de vous imposer mes règles à l'intérieur de votre domicile.
	        { state_doesnt_own_land < 1: -> state_doesnt_own_land ->|Nous avons déjà évoqué le problème de la propriété du territoire par l'état.}
    * Les citoyens ont le droit de renverser un gouvernement qui ne les représente pas. Tant qu'une révolution n'a pas lieu, ils considèrent le gouvernement comme légitime.[%%%agreement_q.rightofrevolution] # b
        Une récolte populaire est un bon indice de l'_illégitimité_ d'un gouvernement, mais l'absence d'une telle révolte ne confirme pas sa _légitimité_.
        Bien qu'une population soit suffisamment forte pour renverser son gouvernement, un tel projet est très risqué. La puissance de surveillance et d'agression du gouvernement est disproportionnée par rapport à celle des individus, les instigateurs d'une révolte peuvent s'attendre à être éliminés rapidement. À moins qu'une énorme partie de la population se soulève spontanément et simultanément, les chances de succès sont minces.
        ** [\[ Continuer… \]]
        ![aeroplane](images/plane.png)
        Voici une analogie. Lors d'une prise d'otage, le fait que personne ne tente de désarmer les criminels ne signifie pas que les otages consentent à leur situation. Parmi ceux qui souhaitent se débarraser des criminels, chacun évalue les risques et redoute bien entendu les conséquences de l'échec probable d'une tentative de libération.
       D'autre part, tout le monde n'est pas d'accord à propos du gouvernement et de sa légitimité. Le nombre des opposants peut être trop faible pour le renverser même avec la meilleure des stratégies. Dans ce cas les risques d'une tentative de révolution sont encore plus grands. La réticence à se mettre en danger en attaquant le gouvernement n'est pas du tout synonyme de consentement à son règne.
    + { agreement_q.agreementloop > 0 } {CHOICE_COUNT() > 0}OK, j'admets que tout le monde ne consent pas à l'impôt. ->break # b
    * ->break
    -(agreementloop)
    -> agreementqopts
    -(break) ->->
    
=== state_doesnt_own_land ===
L'état n'est pas le propriétaire du territoire. Une personne devient propriétaire d'un bien soit en étant la première à la trouver et à l'utiliser (\[homesteading\](https:\/\/en.wikipedia.org/wiki/Homestead_principle) ou appropriation initiale d'un bien sans propriétaire) ou par transfert volontaire du propriétaire précédent.
* [\[ Continuer… \]]
![M16](images/m16.png)
Le contrôle exercé par l'état sur le territoire est le fruit soit de sa conquête, soit de menaces d'usage de la force. Sa revendication sur le territoire n'est pas fondée sur une chaine de transferts volontaires ou d'usage initial (homesteading). L'état ne peut pas être le propriétaire légitime du territoire.
    ++ Je vois.[%%%state_doesnt_own_land.isee] # b
    ** Pourtant beaucoup de monde vit sur des terrains pris par la force. Cela signifie-t-il que l'on ne peut plus être propriétaire d'un terrain?[%%%state_doesnt_own_land.butmany] # b
            Non. Un terrain peut être abandonné. Au cours des conquêtes, il est fréquent que les héritiers légitimes de terrains ont disparu ou ne sont plus identifiables. Dans ce cas le terrain est considéré comme abandonné. Si un héritier se manifeste avec une preuve de son droit à un terrain, l'occupant actuel doit le lui restituer.
            *** [\[ Continuer… \]]
            Après la prise possession d'un territoire par le biais de son occupation, quand bien même le terrain aura été abandonné par ses propriétaires, un état n'en est toujours pas le propriétaire légitime pour la simple raison qu'il n'en utiliser pas la plus grande partie. Il menace seulement de violences physiques quiconque tente d'utiliser le terrain sans son autorisation.
    - ->->

=== services ===
![coins](images/coins.png)
L'état fournit des services qui bénéficient à beaucoup de gens. Cependant, il est indéniable que ces services ne sont pas offerts sur une base volontaire, mais sont imposés. Or parmi ceux qui les financent, tous ne les approuvent pas.

* [\[ Continuer… \]] ->pos
-(pos)
{whatdoestheftmean.taxationpartlytheft: ->condemn}
![bomb](images/bomb.png)
Parallèlement aux services qu'un grand nombre approuve, l'état procède à bon nombre d'opérations nettement moins populaires et extrêmement onéreuses comme le bombardement des citoyens de pays étrangers, la surveillance de masse, les privilèges accordés aux corporations, la destruction de l'environnement etc. Non seulement ces activités ne sont pas demandées par la majorité (même si elle n'a aucune légitimité à imposer sa volonté, celle-ci est de toute façon bafouée dans ces cas précis), elles sont de plus l'objet d'une vive opposition de la plupart des gens, et tout le monde est pourtant contraint de les financer.
* [\[ Continuer… \]] ->condemn
-(condemn)
Une entreprise privée qui se comporterait ainsi serait unanimenent condamnée - imposer des "services" non souhaités et extorquer un montant arbitraire pour leur paiement ne susciterait que peu d'approbation. Personne ne considérerait l'exigence de ce paiement comme légitime. Alors que vous soyez heureux ou non de les payer, les impôts ne satisfont pas à la définition d'un paiement pour un service rendu. Le \[contrat social\](http:\/\/www.zerocratie.org/p/0-le-contrat-social.html) est frauduleux.
- ->->

===surfers===
Je pense comprendre l'importance que vous accordez au cadre légal pour définir taxes et vol.
Vous semblez adhérer à la ligne de pensée de \[Jeremy Bentham\](https:\/\www.wikiberal.org/wiki/Jeremy_Bentham).
> La propriété n'existe pas dans l'état de nature: elle ne prend forme qu'au travers de la loi. \[…\] Propriété et loi naissent ensemble, et meurent ensemble. Avant les lois, la propriété n'existait pas; éliminez les lois, et la propriété disparaît.
Toutefois, cette conception ne requiert pas l'intervention d'une autorité centrale. # s
Avez-vous déjà entendu parler des droits de propriété entre surfers? 
\[Economics, Property Rights and Surfing\](http:\/\/ordinary-gentlemen.com/2012/06/03/economics-property-rights-and-surfing/)&br&\[Property Rights To Surf Breaks\](https:\/\/www.perc.org/articles/property-rights-surf-breaks)
Ces exemples montrent qu'il est possible d'être propriétaire d'une vague, ou de voler la vague d'un autre surfer. Ce qui nous intéresse ici est que ces normes ne sont pas codifiées, ni imposées par une autorité officielle; elles sont pourtant respectées par les surfers. Elles constituent un bon exemple d'ordre spontané et d'émergence d'une règle par la coutume.
* Ok, d'accord. Je suis d'accord avec le fait que propriété et vol ont un sens hors tout contexte légal. # b
    Excellent!
    ->what_mistake 
* Intéressant. Existe-t-il d'autres exemples de droit de propriété et d'ordre spontané indépendants d'un cadre légal? # b
	->propertyinstinct
* Désolé, je ne peux adhérer à l'idée que l'étiquette entre surfers établisse de véritables droits de propriété, ou que le 'vol de vague' soit une notion sérieuse.. # b
    ->nocommonground
    
===propertyinstinct===
Bien entendu, et ils sont nombreux, par exemple le règlement intérieur d'une entreprise, d'un orchestre, d'un club sportif et de toute association privée. L'ordre spontané s'observe aussi dans les régles des sports et des jeux, l'évolution du langage, l'établissement de la monnaie (la vraie, pas celle de l'état) ou dans les arts. À plus grande échelle, l'Histoire regorge d'exemples de sociétés ayant prospéré pendant des siècles sur un modèle décentralisé (Irlande médiévale, Islande médiévale, \[Moresnet\](https:\/\/fr.wikipedia.org/wiki/Moresnet_neutre) etc.)
Si l'on accepte la \[propriété de soi\](http:\/\/fr.liberpedia.org/Qui_est_le_propri%C3%A9taire_de_mon_corps_%3F), c'est-à-dire la souveraineté de l'individu sur lui-même indissociable de la responsabilité des conséquences de ses actes, seule une organisation sociale non fondée sur la menace de l'usage de la force est compatible avec la notion de civilisation. Plus l'état est présent et fort, plus la société manifeste sa barbarie.
* D'accord. Propriété et vol ont un sens même en-dehors d'un cadre législatif. # b
    Excellent!
    ->what_mistake 
* Désolé, je suis incapable de concevoir la notion de propriété sans l'état. # b
    ->nocommonground

=== timetocomplete ===
Il reste moins de cinq minutes. ->->
=== ending ===
{start.libertarian && not what_mistake.stoppedpretending:_C'est terminé. Vous pouvez désormais cesser de faire semblant de contester que taxer, c'est voler!_ }
Merci d'avoir pris le temps de participer à cette conversation.
Plus de lecture \[ici\](http:\/\/www,zerocracy.xyz).
-> END

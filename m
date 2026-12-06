Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B352606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 21:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jucgsLcV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED4C5406A2;
	Sun,  6 Dec 2026 21:11:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jPOYOkEFZ8us; Sun,  6 Dec 2026 21:11:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB1ED40694
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796591488;
	b=lN4LK8oEiwZVN2+4UHpjv8KPv9SZK8VPrILS0GYN9F+Q4jKQ/NGw/ESL0NmD5HxWbZyK
	 siJsV7kJScI10dam15ssf4RAvNrPq1Bbk8clH5RPAwu3++coutMcWr6+5pO517Bqr4tcY
	 TORv9mQNNo38S67k/QKKoRvTaYrL+Gj48ark4WDqVZN6wuJA/FYHN9lWNsWsRtrkw2iZA
	 6t5xvi/U8HhUP2RV/3KTit8uur6yVenk2kOk3r2QY8MDyTu3ssVgDzPf7nA23NeRa1y39
	 BfCWf1flYYGRMiydVSnCO/1AGy+Q61JFSFz5eeZ6jwiBxuo0NA46wYA8QuVZttXqPrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796591488;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Nm/gcWMvNjmcNCae9RayPKLlh/NkMetYn8DmzZLmrrE=;
	b=eLzXFewdbQEJwwdafPz7lljaEh7FeOakW2ocY7p2+CBWylR6ZSXj4BgE3q+4mtOmbedC
	 Lv6fRl0M0pn5XqwZdmq3WoYwNFmaDyE+JXEA1mdprpDuy/7/wG+4Y0Wedoh5nUWP0GSXI
	 ongH6LQBrR+f1nnvy9c90fTAl9fVIc0s1uaLh3NfeH5ExJJVO4u3OAyCfF1X6YvR2TTxK
	 72Mecw4YhPDLyYX3HQe/6NBx7byJZoigiVLN5IbwQmpakPH34BtAg4BPyOC2ryZMZBmZS
	 08riFeFKBSD1KTOnYtEiiM4yegFWmJAes4DHyKar7zdRZk+rMCnG1JWConJIxjf6VsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796591488;
	bh=Nm/gcWMvNjmcNCae9RayPKLlh/NkMetYn8DmzZLmrrE=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=jucgsLcVF2MTVgoOy80ICltQTiYduKJdUAFiu3SiNjK2ieORnzejxR8Nb6Dpo3yYD
	 Ax1A3/IDXihOiEF0wpIotCdGxdPysX/vpoJ8XTApQVx4OO1CJjBdgTTEkXPOlcUlOI
	 qF5elL8X9bBMPgXuc54mP8BMxZUGlYVsDOAp4DCh45LcQ5d1ULId0j6dIMkkQL8fTP
	 QBgWeGkGlpGczpyVtdYggkq2FxjUAH6YnM1ENxJIO/q9t6TDpGc71epkV9AcuwuW0N
	 e+vQjGL5a2Ha8r2vcDp/jV04PNjlOFlqMRpyEbc+jwXV+BRmVpEkyT3faRiyB2rBNK
	 FHqgKZazTRrAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB1ED40694;
	Sun,  6 Dec 2026 21:11:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 59D0531F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:11:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3FEAD400AF
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:11:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 01lcjq7xnPBh for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 21:11:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B753540079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B753540079
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:11:24 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796591482; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:JEBPIIBlqJ13boYLjdZJHixtX0pd
 6Q5OvUms7wK68QX9yeG3d65csb4/pCWUz1ZadpbvJ0iqUuoVAqc/F2B6ErDa4cmgcYjzhV42fSk
 6zlvHUrFQlX+/9dYYxnnQpvJEjRp9tXHxPGUR+XYAan/XWgPY712F3LFRl9TstmYBmhvL5dKIwH
 ADLPitbqaOVe/XSSEfm2uqKUQMc5Tf+iJyiLeYEle7VqYIC5/8VAUwj47fsScno/udN9/MfWQrP
 pPpRbDS4gBH7XC7CufNU7wl1gf/63Xb/hz3IG7430YgA23JrsUkYQQH7Xq30sDmkT/P8yb76M4I
 xc2aZ6jeqc/SJg==;
Message-Instance: m=1; h=sha256: 686xS8muFN0Z9r7ahH5r+ak079XxRy6lqYWHOG/ugSU=:
 3jF++GJh9mr06q9yWnPR78Eqm1QsfLID50NATSBEBN0=, sha512:
 w0Z6V5LJsXVtgawUYmb37AaVoa2jb6tDdvAFU/NmbFUltvqCLukl2CMi8KsdYTznXr2hi9YwIjTevg1wwJBu9Q==:
 pmH9EA+BjIi5ag5DD7u9v0Vfu3/712BeoHuNJMc5euFL3eW4NaphhRwCUvDQ7Sr8eKo23x+LxvPzvD4wONdBPQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N8ofE-1yUnbb3HeQ-00yRBl; Sun, 06
 Dec 2026 22:11:21 +0100
To: buildroot@buildroot.org
Cc: Peter Seiderer <ps.report@gmx.net>
Date: Sun,  6 Dec 2026 22:11:19 +0100
Message-ID: <20261206211119.394776-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:oKQCaR1JIU3p1F4VDSsBiXZ+cFNKmSOWK34MjLaRsINdHsm7T2R
 EyVSfGvRcHIxdSotlvQsfmPgsmnSmbRAm7nkyu072i/2n9tRtBCiTjMUIRIWpBt6kOYva4n
 wsYYn0NhIvARLzxMVDX8Uz5+eL5qQktd5SvkAFdt5fbMIk4v5SwcNpN7v7dhmlDyUiZylfw
 QmyeInsPwiUYuXki5bwdg==
UI-OutboundReport: notjunk:1;M01:P0:jUsuhK1cdnI=;XWpcuCUkFtFKnVPYV9pYclKwJkL
 azEuwsUEH7bf1lRNYbJnHxDZdMExc2bFRgPfy0MzaVGXKV3zlnKeHasOIll3iRxtjFW5VJlig
 VFMtQT8uZkH9tUtwnVVFPAYmxeqyxlcxSdO5nAVF/zb2E3zBTByHV26Fxnzp8DBRcqP3HBXpv
 eNUntWKI09VBMt1Nklk2cPdUAGDsyTULazi7Y3E8VdRJe4LqxpWHM73LVOFkyvY+cNtrH5mF/
 yw8Utlgs3Xv+E7T3j2gVw63FWhtjqTuCVNgF3QOX0LaTXuNcGZBPSiVVMdu6qNQU2BoWaANNW
 JVBf+YcqrPUHNFTAxZ7Z7e5RBjZeYDfK8UxXe0PI4aKR7K71b+qPcTPtpakX6qclN4i5NB6fO
 aM91m2zF78pb3JZkSYnC1x1Lwhh5jpkBLCp6GuwLNMZWAADuobrW3QJughT0qaCtxsWGlA+7a
 bf6lNiGQzXcN0+w5AUOhKXzISvENbIYr8BqR2/Amg8YsevphSoi8kyfkpIw6ZQ9sg1JCFPtH+
 DekYtsMyrF9Ln+wJDDylJHB3qOReMxIMlBZIDaJkJj+xKLC4m8s1z+C8kGwc0w00OU/giFT0j
 mBtUwnLVZe9Gv1hxMjl0S5iADGuv8XQLEoCJ1/LW8LxzSWrj4ATii+mUG15EERV8KBvR5LFTj
 +4Ksrv0XLdqDElTPM+gg1aD/lj5iyb3J3YiWXQiJcLBo0nNHy6mHGKhAE7h1oVLgsl57/lstW
 YBjKDEut6hIYatc2Hd988lHMibEHBnu05Qat6H8v8NF9TeUe+Tm90mZ3wDW0SoyD8DNeL4naF
 Nub4EJbbpT7vKzGODOccaK5SM0P6xl7aXnb6q2YE30hddOt9Z4DRaTOxHH5K3KReMZPBr6/pe
 6QCmulCDvf1E3GjTA2Nlg9Js6iuBN/Hx8ZqF/OnxWiosg2QZOnVobtIOy4iPyYij1nvMDPmWF
 y/fE4+iMxsT1vIQ1iUuXnhroZ/U5ywQnb2Ue0IUuoCZQpil16FuZdwI65TCE3G4/xNPZvoPhT
 b9wYCAsA5Ir+f+CjdD9TkmvLKH2eNRPvQUZZPgpEy6787AHIl4bM3pS4CigDim+sllcNc7HN6
 qvKItXwili9b5V0pdWgHst3vRhjnFu+QC+X/dOZAiztG67EThDVojAOM0YcYoJkD05ldzqVSY
 UumUuhLET4xx0EfvdNdOricltct/moZCOsVgK/F5rjU6PmE/JTPtyrxUyvh8s+E7fSXXjITHh
 LS6uEd/vtXX1T2j3QlwCrWa8/aajMrw1rC3Am0qoukNrq2Z8tGGCD/IFZ+B+l+J1HOZVZMbKm
 GI7TNZrTH2P5DBVOhtuhgFPgATsUsrIlB1OHroo9YmE/lm1Q4kxYtZgz6qSKMcX8ULQf1WuU7
 frjxjqtjR8X3YG0F9sEGIvW0qX9OhRh67cScVRbgcdHW0j3wr096sUT6wiMs64LSNox5kCFod
 wyNS4zDz3QexXfbkfmGkoOBWAvnu28ezYpPRDYn1yp3aJUVTUQ3djDRnh13EvaiswRK8lyiwI
 kkLXkjOyeod6wWF4ilO8DnUDG1N9knRGSi2Fy3yw3smQqtgxO+TSF1E2lq+7eLY0yMj9Nj01c
 U4Db7hbDuBlagC+MkXxEFlark1ugWyb5gQ/q73AmxJGUb/EzTAPtOpDuh4B66FXnA9d8EMJiy
 KBz6udUuk9D35AcXKhrUDgYKALQSgOeTPyTV0BI/Oo0EBKVoXWn7tGVe1GD2NS2jG1qK6G0cT
 F/pAmm0QYBtZ2nEoup2olZLmAyloIAmD5AIgSPKpwxs61uyuqh/KGTb2v7nPLmtiGaJxWrSZf
 PwN2Ldb9KIkpWHB3Rf+C/pzHB+ikrJynikYf3I/HUQO1ugor6j4y+513YrgIiNTvtHX+bM842
 JCuBBKwqDj1vaS7Up96UgS73EKxHBoaJh5WylAmA8rMBHjEFasI/sdFRnjJrpTt7UgQLRM6T1
 KcKKbfwt8f/W0Nht+rYwDBlrKbT3UxRtWjUT5X9j9vN/VRht9pMNF9fceoN7xA1Hvpagg9MXq
 ZfPQzuUKEpeoZ2nZr8CMtxlJLjwphbXr8M6ahriWz0K+JLTve7yVcZSuk6+Jd9QQLpC5Lz140
 YVFKpec4a6FQTGKeyLnUFrVzDjB30vJfv1RU+LuQz/zJ+4QcfwZpIlRDYsCf2xXooEzNODzQz
 gLTgsiZb4IONDRtaJHyXH8qLxh3hkBD9hpr/ph6VX9ybKugVUPi/RG7QDV0goLgvdU2EXAMbZ
 avJAaev/ErK7fN+YLnKbli7h51zARBukGy0m65BtnGni87kpq9Lq9ah7a3YZlLBf6KpL7BuZG
 Y8JekU3t8WjTdaxyePUGjseUyP7HsiyKU1qoIquFi9aB47LTvnG2jujkGYWtiOvfSJ0UJo4b5
 ObAAMGKawzcVla8Q1vEyOqGXtY8Ie7sDh1FMR/5W4W2pVnx+W8/hghQA11XzoIuG2LMMiQF6e
 IzUFg/WCnwxHJpjHIkNfCxfnjr5Fm5RE2M1Xguh+CCSRgjUXgJMBaz99AKm0J87PpN0pQQ2sT
 cKctjp2u2Ig9nrXxRsfX5o2nFWZrJ/PCKempQlVVIxZoQ3au7MSJHgGdZD7W5ke31XEYAOr8K
 esfCL5suI8JDWiHtyHdbKpKLM2lYHH09pobeYKlyWdG7qV9kP2LuGtyAw1blPhqt2Pct+0lPL
 MaPo/VV+rGFUqKCuBulZOWGtGo4aPRx0vkeKY0KI1Bi/xOWVTxgV1Ao5Qs6+cpTs+lxCaJDRI
 8ImJJpw9I/9MlHmgB/gS5t6KZTu5amolsWKO9HTwoiXXRHSLd8dzubNH/XBhNHVmmqTK+ncxZ
 9S6FmU0OpoJ0MW0xbl5iDdQRADxYp5uM7NsadtPfZicC55mA17jDQtBwVEOaL2FRrf28gTzgh
 lXZOrHcmg+PJNsWiN1YP7hv1jvBeLPjPMjH8vqu4YTnwQbKeljQCAqlSflEws7QLupvwELdHn
 9L/EFs9JTkiUclWgTXUfUzzelRCYkeWGosoCCBFtPbtBDagWZJelpHnn+G+PtdjSyNeCl9EHy
 7stfUFGXTykULZKZkcPA/bGvzgnAKeVOSnCgFm3qOx3LdsT+bNzN59Kj0ADVhRy+C+Z8q1+kK
 Glq/Z3szaMpKn5MzVvOn2YAn+blDma0gOMnZt4Ruv7/lwYyYgv/xe/WdkvpYPcgA/5p5ji8nc
 cpoMlLDhRlTG18y9RrvgzSoJegVQOEDPCr/Jv38OlQPtmrtMuf1YKA8n1iufMMj3+1BmciumN
 Xa1wlDPEN1k+VfIYhWH4hE8Xziwk2gdarS4mtsli59+dldE9KNqCpQ2LAD2yXnXGRPsshV8JE
 u7BpP2fvZfJPk18bucQhKBD3W/bxsQgw2FHuiRSR+0/MeycOgCYIVe86AshDdXOphQyYhsd8K
 3WOzHPHkpSLq3S+4S2yw5xy4DKYtgXW7rnuH+KEXwpjqpbBePnutMrdUH7HcZ2kiQzDTRDhbP
 RKdWiv+UPYREStNb/4XMKsQvUFiaTfdtZABRXwHGyamSy0WJDUAwXDaW/8+doIlx+ivLVUtrw
 iH8Bgr59+qTabZOdDGkBU/eN1e5vkXMlbFGwDbSuPluJiUE8r8O7ZeoB4vr1nzCRt5hSnZNYJ
 irSdlBo43S6+VTpxVeb4HN4eUwb9+lXOfF8mCXMvImBUMcC2jk0SiKcLK6FlXdbYXED2LyhsJ
 PSiIRoBRfmHYAqB7b/NGKInDu2aLrg6hQEFXQ0GwPvScm5+9q4XCo2IrjbGAqiEvNZik+p67t
 70mguMIhQbR561TU4ESJtWgAIDo2adNYBNbrYJVHfOg9AkRxHZY3A6IzKZD8igQR/5QdhKj7R
 3pBGpqti8hw9uVzKZ1AAgBFqcW3Eb6j09w7clplBXbgfXa+aLZLhnHga+73oL26SDjgXXzzG8
 iH1zfNTIw/+XWwxL9RP47u7qJFsd9pLKeZVcNN/JkRJDettZYHOeDJI3/hOdbsWOQbUPkutp5
 NGVU1/qOt/3ZSiA5dovpJHE7scd2ANg9mEj4XNH1u/4R5bjfmJp+y7/QtHPzOtLHByDp5LD7n
 akUt5bIdthpSTxAOYP0rp06juHZDrr/SkwpRTAAmJ4blSKCZbqruV9HghZ0KQ/8XFG81BXrhy
 D080SXkfKDy3zrf0Dd9G7hKFJ1jZz9nMHlZSPo26DIAPa7BpaSBGBZHoylCisnolizN0HacTH
 bUbNDpmw6VULsfNIcRveBwq+6WqFOsJb72AGbcIcSWZtgQE/aIjQ0fn8FJGNmE4UcjIwCN7Uf
 dm2nt5CHg7313W1gjwq7z/cA9Qi62mVx+hgg8iajqWDlv/fNptsIsGbF867SrBd4pex1AF4fA
 3e5e90sOQXxMW8HDvpvkshYdUdVfeCwBKVQsjoBS3Bpzs7er3ZZaMc7AbuS6ETEI6ufIBLlbY
 uZjJt8+L8PfUdj2N9ACUw1rY/yIdYxfti7dXCjVOdK7tup70hdeGL3E7ZLq+S0Un2SdF1UFnN
 qm52j0hZJY4uYb7n7Ahk1X4stIIIRJly+MTry4Ya5Op9l9XPGaahIk9WooAUnYhYBnv87jxRn
 y4wdr8so2DzLm+ppp0YTaWuAy6/e2ViVmCEwUlbtGY2C3g+3aoncRoulZLAMxLhS21MXHu0e1
 7BluLPM/AOZ6Ku9g6HDVk4OpjzGzQAd2FnvuhssJS9p0KcM0MU3N93SsXxUAzZrhwOdWizzzz
 T+O/9E2JCtTNSJiTKDZwUfzEj/FXV4Z55GaKvFjG8f6vELJmm4XYmGHLyyUfWYpkfJwHBRHGJ
 4edTnXKjg73ID3J5bqeoeT/q4aA3b2nKFUzOjebpUh7HUoYJwFJEnkOVGz5I/RJOLuDnJ0UPv
 Qqae5LIRSc1/pQwVWmrGJW8H+QU3JzzMMOwknJ9fzZ8jqP2uDxN4HGHyEr1k94Q4SNcxXQ9zN
 Ym5WEbAt1dD4qJDfyXDGHzsPZLlnZYfF0ZN9s74aBe0pPbjrqoNbtqkKvemyzrcYZJmBA/z9k
 3xC7ftu72W1+dQPGWbQB3AaVYBnQ6beSDOGAEqiLlPfwMmTYetH3ewEGc+H4oExzHC8+bkqAK
 bYOj8ezTeQiq28DVcpqtdBXGEjco0xz7QCNFdRLhrMWSpemXvbu6o1GcE9XyDtG4hm7t5IO9H
 9e3Vag0R/KpTFG8whWQBLPheq031xc+aoyYMiONWtm/t++gMtKDJfOpmcrDQL+wU1RHosDklU
 vmCbZbgWyOep1C3BvsdJR4W7YzNRGUWitnjK8IaETlzsMAy39gH4fPh1Vc/M/GuPmaEGuDhaR
 PsLWfrzGFZWJFFDTqE+UrsSkq937kNtss/eKb6/JggXShOi3H1QZsZwydpG9fqOHL1qvPlrz9
 rSL8YeeebG44WpMQERqNPe8rg6mNTYjjldthZKmFpJ7lMajP31hFqZjN43kgltyufYGQj+atC
 ezn6eYh5d3AvffAiAIPV+5x39DcG2DOKcwhB3yFSSehiGctCxPFHwnLv8YCHqzcCHcHrgWzmI
 To+nEcbaUzt2DCLP7UX5xi4hY0ovSnDM0fAT5SFGT738sxljEoNIWEBhM3ow6/oLdNUs7pzwe
 KLbyyNzVhBrsDDIF9qHGKBr7MoG1asrVEWvqabi+JkSHMaybCN6AF9RSXzAXpRgH+pXlAb9Vh
 dK3l3tPA3KQbR9NeEhmhVt5OCi8XqxkJGTsFOMAUOLEPvwhMlMXfIxIqjSam85n7pvEj0Qlti
 JzLXqa8f37VH8JCtEiaE7HBsih0vwZ9oMMFFoiPABn/K805Ag22Xi86qYszgkRnX+DeH8hvUK
 xQrwwTum/2kipttUzYkGtaPCCkuvC/RxuomT5KmaQlSpS5IzXvK9GW4F7lFeX/GSxO/jamSZa
 rM/vN2TgzcOJ0EC9cq/77xOlxf7NZP/ED7L+eIPbw0rh+5DUK/bA+iJmJHIGtmfrsGfYoxuQ8
 kbm2Xfz3JseF06FZZWwl0QikyFMJDxwB3r+tUEcxuCNb7zqpF2muPzd5+37qjn2b6asMHe+hd
 4x9Jlz97klEsEygvEVgTS956mD81PTJevb7Cc+3UmSI1+CfIeGzAeBRq5gUJO/TgIV+3NHeoh
 6O2SGhF3oBB5VwdKJDJwQUfzOByLcqt+FdW4oIsvmoj/Rm5eOkNTFfEIZ2LQFE0R6TkU6rJpg
 +Clm4ZSOXbnXy3mkA35fo0PldRzK6x8wnZj3DCF1zVApAeb5JxWy+EPEEEUh9LRJ5iKBPIoDq
 3q2u2qCA8YTwxieKMIs7d1hFKQh7BMNyfZdSiRsP0zjuzMLfC03pJfAagpuqfHnJb7VINyL+1
 Q+7jMWw0MhOrZaLQBYWcuanYslpMmPUdGmGFT4QOdqwr2yIREY0uiirCOJMrsnYau+1QF+kii
 eSINXc9//8eDKxtPFe9GS3XzRKb/8+nYsOFCFJo1LvsIlb59pglrlV5l85YAzjSj3O2md+3vl
 42kY9gpQABmd5W5I3K3Ykp+2djdDPs/zc89a4mq2I3j0yXjxwcdF/viBaiSanhEva2pGruuCp
 M6fIAW4HG5SMIplE6jLwYdoy8UeV8yBkPbSQ5kY8JvaLG9zUAM87EJecxR+W5LkNWguTuakgn
 RnP2It1L0nOxUnMs3ShEXya+tfRTw/qZuTlKi4pqyql+GzNndd/gP38XxRas05kWZoNnFU76z
 WFSSlvpFW5uyuVEcqzu15wceLutoSq7461d3311Mc6xV7KX2BkruQkkuf/K6Cxb1JFZhwOOsU
 plk0SmVyrFcEpS3m/1nyXt7YgcT+ieH6eDHPuTmskYt3qqF9djFEvwoQWuJeGc6ofPPz3MgfN
 YJ3LXUDkhD2qie4MEvf5wY3J2/x5UmX+RdnTrbe06DSFD73hbCO0V3CFnu957/771st5JhIGn
 ZOeqFMeY7m4e0zcI/5tsEnFFxpopv+dNTGsVmSDYGCQHvDurXRGUxJV4AK4SyzFocey2gj8Fn
 XCClthfwdv2GflDE6bpE1Qb0CTra78VG5gAoYQS6pOIZ0/R6LGthLaYsH7S6caCYyRhyKBJ4Y
 yZYEiqsKpTS1ejL7wdKwG3nNaGRF9rj7a8gH+vmzHEPicdbZ4klowmin1pqcpKh9SOWMKKJdr
 3sJd0l0Dp0tNzpmHqI63UYwSdAbcr8o/5GRXVlBx0/d6pu4b56k8dGTRex5EpxW4cR5aF9ZVz
 6TebXa+d5Blpqb9aGQ9mu5A7vR80zsyTbNACMPsaC2qCcVgrb5CDm/e5OM8SfRXUyDQuKo/Eq
 roILuUcAmYg+bO/BOz2ajX/sq5r29iwRhxbAaKumjGU8gzeVwR8mTC2vli3x7GVwFcgmQqufA
 cYQ=
Subject: [Buildroot] [PATCH v1] package/linux-pam: security bump version to
 1.7.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 1.7.4 (for details see [1], [2])
- fixes CVE-2026-137898 ([3])

[1] https://github.com/linux-pam/linux-pam/releases/tag/v1.7.3
[2] https://github.com/linux-pam/linux-pam/releases/tag/v1.7.4
[3] https://github.com/advisories/GHSA-mfg6-j8xv-3fvx

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/linux-pam/linux-pam.hash | 6 +++---
 package/linux-pam/linux-pam.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/linux-pam/linux-pam.hash b/package/linux-pam/linux-pam.hash
index 8688dc2af6..23761ed72f 100644
--- a/package/linux-pam/linux-pam.hash
+++ b/package/linux-pam/linux-pam.hash
@@ -1,6 +1,6 @@
 # Locally computed hashes after checking signature at
-# https://github.com/linux-pam/linux-pam/releases/download/v1.7.2/Linux-PAM-1.7.2.tar.xz.asc
-# signed with the key 7BECFE3AF7B280BB52FF77F104BA4521C996DDE1
-sha256  3d86b6383fb5fd9eb9578d2cd47d92801191f4bf3f9bc61419bfefc8aa1e531a  Linux-PAM-1.7.2.tar.xz
+# https://github.com/linux-pam/linux-pam/releases/download/v1.7.4/Linux-PAM-1.7.4.tar.xz.asc
+# signed with key 04BA4521C996DDE1/FB3DCD19FF874735E4F61CE64E9FE8522F160EC2
+sha256  c343f85891c6fbdd039599612a63144a4c6ebc1b74cad7cfd1e49315d67c0ab2  Linux-PAM-1.7.4.tar.xz
 # Locally computed
 sha256  133d98e7a2ab3ffd330b4debb0bfc10fea21e4b2b5a5b09de2e924293be5ff08  Copyright
diff --git a/package/linux-pam/linux-pam.mk b/package/linux-pam/linux-pam.mk
index a4be4fa3b6..d1e57d3236 100644
--- a/package/linux-pam/linux-pam.mk
+++ b/package/linux-pam/linux-pam.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LINUX_PAM_VERSION = 1.7.2
+LINUX_PAM_VERSION = 1.7.4
 LINUX_PAM_SOURCE = Linux-PAM-$(LINUX_PAM_VERSION).tar.xz
 LINUX_PAM_SITE = https://github.com/linux-pam/linux-pam/releases/download/v$(LINUX_PAM_VERSION)
 LINUX_PAM_INSTALL_STAGING = YES
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8786A606A335
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lhmgx/nd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 54C33403B1;
	Tue, 29 Dec 2026 13:16:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id St8jFt2xD8EO; Tue, 29 Dec 2026 13:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9CC9740306
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798550191;
	b=EbrMZmV+3SI2cCrnm9utNT0cOqUG0URY3ThyF35EPavdSiFrvCWVA+9hxolYYL0ZMR0G
	 Rzj9qkvGZG+WSOdLtZ5wA0PdpVT4CT5b1bSs4ljSOTgWrlJ2FD812BRD3d8ak7lVhRj7p
	 ZCqISpSK7VUHHvna8RMYOMX6qQfuTc20G7uSEXLL7ri+p8jFSb9Z3LTxMalDfRmUEo53n
	 vIAfKYh7UPt9R+oo86GmB9InIIl55QAzg58x1XxIjdKPxlRntk7OjYqDNC4dDZ3Xxu4QU
	 V2eMDCreKzJWdJI7+CDbyryY3Os7y13tydzTVksa67vHT4P3L4x7mAWbtJu3AZfPUCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798550191;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Feedback-ID:X-Zoho-CM-AccountID:
	 X-ZohoMailClient:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=hEcFbHh/5MVWXZ7up6KOcM9dqdmkyDDtt4RN0pwkmEo=;
	b=TwLCcj/S2Zf4t8eGYQWNOOiyAp6dw2F5VQ6FA+yqj7p8slxFNhmJh2VUFnG5WW0egjs5
	 rKX405w+8c81esvsIy/hcW4QXKkt4R2Zx3elU1LwWwAMnm1FOOb7Dq740GXeyRHXKkAb3
	 VY/nUS9USoztu18hZa7e/DiFl1uM3ujN/um9xPebbqKF71gsNYMJfBgMsYOBxKOtjESPP
	 bk1OcmuFck+w/mf5U75h6szmwsMR7YNd4vO/ny+iit6x5O7BqGhrzPtXPyNxRJXCkaj9C
	 QWOoOGrBZeyC46pIqJqInG4CPgYzUogeNA+uVQLvPKAtPS7QoFAKfhSOsA8Vh8IvdoA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798550191;
	bh=hEcFbHh/5MVWXZ7up6KOcM9dqdmkyDDtt4RN0pwkmEo=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=lhmgx/ndQlRJNOD3/aNmMarJgzueyMm25LDSPyPUOOL4+pGQjH4TQ0E1M5IfUzfGI
	 lOqFEUnYGDpctHz+5ELJTvyGWzluNbo+O4Dv7A2llD5b2yfdUW4g3XmkfPitJCUtx/
	 Hp3MDZ2TLhfPVX1wA54ng2pmXqOL3LmS8VgWuvSX36EfVoWRd1r4Hw5HaHozOg4zJF
	 Il7j5AfBVfNdDZo9pRm/bdHaeG0gus4LAyqPVPMYzw5FnIw62H9g56dKIAvzTMe3NT
	 IYPLhFcVDYyHE45tzVscDb9+L02PW07IMGCxPfqQwYl3/ZXiEeCCsJHcAnH2xtHyvJ
	 DZmeR7i+HstOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9CC9740306;
	Tue, 29 Dec 2026 13:16:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C0B18296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:16:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BA9634007C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:16:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y7Xq2HbsJS_e for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:16:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E8BA84006F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.92;
 helo=sender5-pp-o92.zoho.com; envelope-from=kingxukai@zohomail.com;
 receiver=<UNKNOWN> 
Received: from sender5-pp-o92.zoho.com (sender5-pp-o92.zoho.com
 [165.173.182.92])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E8BA84006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:16:29 +0000 (UTC)
Received: by smtp.zohomail.com with SMTPS id 1798550183099576.4249509347518;
 Tue, 29 Dec 2026 05:16:23 -0800 (PST)
Message-ID: <5217f676-ad4c-4254-833d-8a79a39ba29b@zohomail.com>
Date: Tue, 29 Dec 2026 21:16:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: buildroot@buildroot.org
References: <20261228163833.137317-1-kingxukai@zohomail.com>
 <20261228164813.137644-1-kingxukai@zohomail.com> <azN60eaZZ5pjXgrB@windsurf>
Content-Language: en-US
In-Reply-To: <azN60eaZZ5pjXgrB@windsurf>
Feedback-ID: zu08011227d102122ead12d78ce8d002cf0000f59183601783842a5f75459fd63d34d1227413d5279fa421a1:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External
Subject: Re: [Buildroot] [PATCH v2] package/python-farama-notifications: add
 missing host-python-wheel dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Xukai Wang via buildroot <buildroot@buildroot.org>
Reply-To: Xukai Wang <kingxukai@zohomail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026/12/29 17:19, Thomas Petazzoni via buildroot wrote:
> Hello,
>
> Thanks for the patch! One question below.
>
> On Tue, Dec 29, 2026 at 12:48:13AM +0800, Xukai Wang via buildroot wrote:
>> Since commit 13b242fdaf77, host-python-setuptools no longer depends
>> on host-python-wheel.
>>
>> However, python-farama-notifications explicitly lists wheel as a
>> build requirement in its pyproject.toml, causing the build to fail
>> when host-python-wheel is not available.
> And does python-farama-notifications's pyproject.toml lists wheel
> because it's really needed, or it's an oversight from upstream?
>
> Thanks!
>
> Thomas
|Hi Thomas,|

|Thanks for your review! It appears to be a redundant build requirement
in upstream's pyproject.toml. Farama Notifications does not use wheel
directly, and wheel is not a runtime dependency either. I tested Farama
Notifications 0.0.6 locally using Buildroot's host Python 3.15.3 and
setuptools 84.2.1, which bundles wheel 0.46.3 internally. After removing
wheel from build-system.requires, the package builds successfully
without a separately installed wheel package. The resulting .whl file is
byte-for-byte identical to the one built with wheel installed. I see two
possible approaches to fixing the autobuilder failures without waiting
for a new upstream release. 1. Keep the explicit dependency on
host-python-wheel in Buildroot for now, and remove it once we update to
an upstream release that no longer requires wheel. 2. Carry a patch in
Buildroot to remove the redundant wheel requirement from pyproject.toml
and submit the same change upstream. I am happy to go with either
approach. Which one would you prefer? |

-- 
Best regards,
Xukai

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

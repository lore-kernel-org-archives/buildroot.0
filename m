Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C03606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OmO+xqOr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE58A80769;
	Tue, 29 Dec 2026 13:21:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K2AJDn4l1Qt7; Tue, 29 Dec 2026 13:21:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CD36A80689
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798550503;
	b=PSokj5qFBtwX6N5XpunNutHmvBv/qUVPsV53CuXPm1+8H0BH38LDZPEtY7U8ezwM+kLJ
	 Ba6RCT6qPaPM93IhARlTCl60/kPdEMiMvarAcyQ4WHB6abG8MUr6mXWKKeNzGdt87csd2
	 SlBdYEPINIlT5j8jy/GswHjm2ILi0xYil4qbS3CkOcJKq/ek+1+q4vWm2RiWUnIaaizSS
	 /FZa2Y9UsM8XuzTrmp6kgHnCCYeky/07tDWsBYlIIe7OEQ+HY+1E/J1nG+IEq6wlX+V4Q
	 2R8OpfkMgUrpd5LNuBcW8a63Lyj+KHHatuK+8/7FgKcG57ES9ceqZauRQqKD1zlVIrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798550503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Feedback-ID:X-Zoho-CM-AccountID:
	 X-ZohoMailClient:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=JpvuTNTTu9Tc2ZPCaaQebOhMklqfnE2BaIMteDNj8sQ=;
	b=slUkOSBM3yPlwBV88IGMW+A3Foza1KamjDpZ365u+1QmvySv8xRgSUNcs8plITRjp6dh
	 NrV45xgKPXB7ree0w2d9LwFrwtR8Zk9SuP5kgqmRKF5J+NomPRra48g3z1yJ4FTa7Ni7R
	 epR7CgcEdnHgOm0bOafGO60G7yttORIGA/CH46YjKYxnGFPJgb4inzjKmIMiAmnPl77EL
	 HwipYL4sA2Wf95L9htMfWQesS5F+9cJzcSKESZ8EtLvr58geiJ7Cn9l8bIWqNbwxQZ0Xr
	 EuLptojTu+tDoDipdvJLjuWoB9wKsUH0YAwFmaAsnDoy8C+SXoS18g/xJnXhBGBrNyw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798550503;
	bh=JpvuTNTTu9Tc2ZPCaaQebOhMklqfnE2BaIMteDNj8sQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OmO+xqOrGaZQNovurbBsokf2XAMK1ad9hu9+rVIdbmKVfYuoaK0UmYPIl3mJ/571Q
	 HQDHWYkpy9Qsq2CpiOVLXup0sSsznoR1zMQvNoJpug+M2QW2D/gp4WRmoHByAS/Xnl
	 tlNtri1pAzLq/r7ah6k2Cx20pqI7GAwnc0ZXe8ySFPXB1K9iro825j7TMopFVfjOVb
	 djUHXdvl9Ldy6vd4PE+5MR16EDTggzSxNmIctL6GIvxHLcMHJcsNuXiOncoj0/ReGC
	 PTi2ydJ4U35i5Hv+d/0uyDBmfoL1GN+aE/x1fRgI5XJQbtt3YPSWcqh2vzrHPny7Ck
	 eFP8QvF63uEKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD36A80689;
	Tue, 29 Dec 2026 13:21:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A687543
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:21:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8C7C2402FF
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:21:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vWjL4zPXjbzT for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:21:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7658E402A2
X-Greylist: delayed 122 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 13:21:41 UTC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.91;
 helo=sender6-pp-o91.zoho.com; envelope-from=kingxukai@zohomail.com;
 receiver=<UNKNOWN> 
Received: from sender6-pp-o91.zoho.com (sender6-pp-o91.zoho.com
 [165.173.180.91])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7658E402A2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:21:40 +0000 (UTC)
Received: by smtp.zohomail.com with SMTPS id 1798550491641661.4603194503612;
 Tue, 29 Dec 2026 05:21:31 -0800 (PST)
Message-ID: <ff0c40b1-2b46-42a1-8f18-dbd5c73a10cc@zohomail.com>
Date: Tue, 29 Dec 2026 21:21:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
References: <20261228163833.137317-1-kingxukai@zohomail.com>
 <20261228164813.137644-1-kingxukai@zohomail.com>
 <SY8P300MB004130920EEFF4C201CC2670B521A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
Content-Language: en-US
In-Reply-To: <SY8P300MB004130920EEFF4C201CC2670B521A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
Feedback-ID: zu08011227bbc9883ecce3d04ebfcf22790000fd07bcbf5872baca1b72d2190eb1660464c042c329a28fd89c:ZohoMail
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026/12/29 14:07, Fengwei Tan wrote:
> Hi Xukai,
>
> On 2026-12-29 00:48 +0800, Xukai Wang via buildroot wrote:
>> Since commit 13b242fdaf77, host-python-setuptools no longer depends
>> on host-python-wheel.
>>
>> However, python-farama-notifications explicitly lists wheel as a
>> build requirement in its pyproject.toml, causing the build to fail
>> when host-python-wheel is not available.
> It would be nice to reference the line in pyproject.toml in the commit
> message:
> https://github.com/Farama-Foundation/Farama-Notifications/blob/501c65764d2f412a65669516edef6c1a11dd64c9/pyproject.toml#L4
>
>> Add an explicit dependency on host-python-wheel to fix the build
>> failure.
>>
>> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705
> Please include the one line summary:
> Fixes: 13b242fdaf77 ("package/python-setuptools: remove obsolete wheel dependency")
>
>> Fixes: https://autobuild.buildroot.org/results/536053795e3187b3f28d8872f01bc3e4ca0dc367
>> Fixes: https://autobuild.buildroot.org/results/926fc89baecd456158a3d28560d263d980c51d3a
>> Fixes: https://autobuild.buildroot.org/results/6cef7c994b369c19b87e09c3e5c21ec211e66761
>>
>> Changes v1 -> v2:
>>   - Remove the unrelated python-gymnasium patch accidentally
>>       included in v1.
> The changelog should not be included in the commit message. Please move
> it below the '---' line.
>
>> Signed-off-by: Xukai Wang <kingxukai@zohomail.com>
>> ---
>>  .../python-farama-notifications/python-farama-notifications.mk   | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/package/python-farama-notifications/python-farama-notifications.mk b/package/python-farama-notifications/python-farama-notifications.mk
>> index 14759d3b1d..691f124e91 100644
>> --- a/package/python-farama-notifications/python-farama-notifications.mk
>> +++ b/package/python-farama-notifications/python-farama-notifications.mk
>> @@ -10,5 +10,6 @@ PYTHON_FARAMA_NOTIFICATIONS_SITE = https://files.pythonhosted.org/packages/ec/91
>>  PYTHON_FARAMA_NOTIFICATIONS_SETUP_TYPE = setuptools
>>  PYTHON_FARAMA_NOTIFICATIONS_LICENSE = MIT
>>  PYTHON_FARAMA_NOTIFICATIONS_LICENSE_FILES = LICENSE
>> +PYTHON_FARAMA_NOTIFICATIONS_DEPENDENCIES = host-python-wheel
>>
>>  $(eval $(python-package))
>> --
>> 2.34.1
> Thanks,
> Fengwei Tan
>
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot
Hi Fengwei,

Thanks for your suggestions. I will address all three comments next
version.

-- 
Best regards,
Xukai

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FD1606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 12:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LpVNLjJJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D677040536;
	Fri,  1 Jan 2027 12:08:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0AaCH3mVROQT; Fri,  1 Jan 2027 12:08:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D567C405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798805313;
	b=PlVzJu62K21fXsZxdUCP8ksroukJS+2kBFKJYCjwOZeanQOvXYU7ExNVwqHurX1FpXiq
	 bKjyDlWDMnNVyOGMRGv69gMAebfqb8/C0urJ29SYT2iOAL3ONkbrpDnVcmjKkwIxvPGCl
	 9jomAAfsjVSQ1RuTphFrrhYezsNateeliOMX9TXbiUpu4OLv5OH2HkEc9Umogp5mLi3e4
	 C9gAtDG9xugkMwSYm93p0jMHfSTYwJ6sIHEhvEkAWg8d2LG3xvncyiPzy1tatLsmK7EkP
	 JHlZhWMwSIsfiVRAvnKoVR8ngCyS3ovgHLKbhVrxLCGsYEH4Oc0kRCLaNehdAangQXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798805313;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=kxSlxWlrw8TNq/y9xmbCFL12D0l0+ulZTU0p2pGOdf4=;
	b=FnbB+sKOsJYFRbEu/DdygvnEzH5Z1VQ6q6pBToTfJ/OYCSzsixqdR5XLhHHSpNg3AYV6
	 PPK4HwyQyg/GKqzpvrZz4XWBTP7o7q2nkRsUk/vlqT6cX717DNT21rftYq+k2AtMvt4RF
	 8jCZVtgiKMVqLXVmc8z53EVqVqlyfm2P6UsriFSyX1pEa6EQtwdFgTx3ZeaKP1rmw9mXg
	 7Igl4Oa/FCQPatOdTQ5vBPouYLhs3XmtfJScBJHxTSn0w5VKGMiapEYgK31lhW2vXc0+z
	 skDrb4aqk+NZIPBzwdEC8GtIz39wDgJyx/9R95HL6OIWOC9BfAuFN+k509PDKHh6v5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798805312;
	bh=kxSlxWlrw8TNq/y9xmbCFL12D0l0+ulZTU0p2pGOdf4=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LpVNLjJJu5mhRnsXIlNJZuo4etiMFa9zdFIZfZ+y5bvSqVuFVJAd3hrYZfwQ8FBR4
	 +4MCGKj2MiPHhABVrkYE1CAfMshKhiN/jXHD1YgqhBL3V08ok67NgQOg0LcxiZkmHU
	 FXiuKZT7qyyWucj2c0IReLFiACJEMlRj71hcZ1gjE+eBwKbSNpa+D8W/AGPXLMIWwf
	 AqVEilHHCk85vzacPqJOP4Ojhuuk/psvhPA3n/8pFkkDoRshgYsiK+75xElPoq6ymP
	 hp33HMIA8fGQUz0SuRKR9LkBSLquRokmKgkiGAT0DoYFbh3rjihYGyy2h1qliLMZSC
	 1GfelfF1KNHWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D567C405D7;
	Fri,  1 Jan 2027 12:08:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D52E3C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 12:08:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6F09B60877
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 12:08:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id miq9dLGMOVwY for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 12:08:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2DD2A606A7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2DD2A606A7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 12:08:29 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 3F2F060129;
 Fri,  1 Jan 2027 13:08:26 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 13:08:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 13:08:26 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261231130348.50881-1-thomas.petazzoni@bootlin.com>
References: <20261231130348.50881-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <bd8e69081869f841c69b0a2b74fef84f@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/libmad: fix build without C++
 toolchain
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 14:03, Thomas Petazzoni via buildroot wrote:
> libmad 0.16.5 builds with CMake, and its CMakeLists.txt calls project()
> without specifying the languages to enable. CMake therefore enables
> both C and C++, which fails when no C++ toolchain is available and
> Buildroot sets CXX=/bin/false:
> 
>   The C++ compiler "/bin/false" is not able to compile a simple test
>   program.
> 
> libmad is a C-only library, so add a patch that restricts the CMake
> project to the C language.
> 
> Fixes: 
> https://autobuild.buildroot.org/results/b37b0791d175a334c714fc4544f3fc97ad3f1788/
> Fixes: 3654c06975b5 ("package/libmad: bump to version 0.16.5")
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Applied to master, thanks.

> ---
> Note: the upstream status is pending because I registered on
> Codeberg... but I'm still waiting on receiving the verification
> e-mail. Maybe someone who has a Codeberg account already active can
> open the PR for me?

Since your patch was merged upstream in
https://codeberg.org/tenacityteam/libmad/commit/29e51a7094133ad1afddb52f0ac36e9f30f3d36a
I updated the patch "Upstream:" tag. See:
https://gitlab.com/buildroot.org/buildroot/-/commit/742c2418bf69e890e458287c11b5ec727967f926

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

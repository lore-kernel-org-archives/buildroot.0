Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BE6606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 01:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=if6Ic2iS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E571607E0;
	Tue,  1 Dec 2026 01:48:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yj6vo4NVDsWJ; Tue,  1 Dec 2026 01:48:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 71029607F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796089729;
	b=POy6hy8iUXYePPGPSNbV5kUIaRo7pzzhV6u+2oMcqmMwXqJwh94bZVQlkus66QX/qMB4
	 koYM1xeHi4Sfo5OqvefC6P0bhLbwPTCZ3y8/3WXhJEVRpNvFdtO90sYgfnK5IjyQItSlL
	 1ONfOQTOOSa2BgFuaOZcEoBYuUwIs3JkLf5NQUsvmDpBWTsWwkKGkgtv44IOnlCVN/Ldw
	 1NX9CTZLLvb4tMD0AItWNCnUbi7qerZKNnzUQuV26UiUJNp9RN5l4lvmtLFG+gvzLm1E3
	 XAIL4B/wPjzor6GJrIvbsphh5AED/LG3PPvh1YSTODnWhW5l8QdyyX91jfdvNZakhEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796089729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=gJv8XEMrescootdHws0f8eProTmyjLl7ro3bF4EW2qw=;
	b=TT9yGwjLZZXRQGVQpIp6wsqN5dT1RVB26uKflVkU2Eho5imHA7DN9LBORauEXohvAC1P
	 3J/Qh983YsL4BY+WI6w3IK1m5vQZn+eTx7CMltOkSo5Yrc70P48C03yLgmMJbpRIzTU/b
	 GW9N+ZGAoCswePLrzY+PpoX5vNym7HL4s4GYm/3pc8IqN17GB/Qs3aYG6sIbVD8PM96Xf
	 gku3FEO7rrF3yaN6wXrtBaxX9mlBIAWxQJI/KSHqzpU78hxBBYI1RU6QitZBeTb1YAm10
	 WHDi/QYMCUDrzA7ILOh/UxUQZLE9iXRLn6mm1HbKTHn+90EJEF6+Ffop+7/04yTVERA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796089729;
	bh=gJv8XEMrescootdHws0f8eProTmyjLl7ro3bF4EW2qw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=if6Ic2iSwUdis+FEy+zgWY+ZfEO1V5REL7+NjJRa6IJvVl3fkXXsKeBIEGD91Cm4d
	 1XQC3Ame+SRbAcXw8QgBQlMLNUEyVeU1aatqz9MmCxB4ZGweUqwRnuzGAOzg4W+zVn
	 S9TXwNveOoVdvhUpGLfvRNEDqDouopTK1klWugch4DRSC9HTJeEFLoVEW99Yv2cKMj
	 LlWRoNydHxScbFhIa/eQcv0zYaw/aSgt+koRVC3GLRMMZUHOjrXlnaRX9zHtdNgUCh
	 YBUx8XeKTqksNnJgLAldBd5pr8g5yvH4uJwVU+mn/VQLJ4ICwFeTXYKu9SiclDY7W5
	 1dSOtgoIr4D8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 71029607F3;
	Tue,  1 Dec 2026 01:48:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 66989325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:48:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 402BF607E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:48:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T-DHpNaAQCFL for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 01:48:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 826B9607F3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 826B9607F3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:48:47 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 2BDBF2C81E94;
 Tue, 01 Dec 2026 02:48:45 +0100 (CET)
Message-ID: <6f01b18d-d0d4-47f7-9409-b9312f91c3a5@bubu1.eu>
Date: Tue, 1 Dec 2026 02:48:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>
References: <20261130171408.3637890-1-fiona.klute@gmx.de>
 <4fcb1df7-99bd-400c-bf47-4458351355f1@bubu1.eu>
Content-Language: en-US
In-Reply-To: <4fcb1df7-99bd-400c-bf47-4458351355f1@bubu1.eu>
Subject: Re: [Buildroot] [PATCH v2 1/3] package/dracut: security bump to
 version 113
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 02:41, Marcus Hoffmann via buildroot wrote:
> Hi Fiona,
> 
> On 11/30/26 18:14, Fiona Klute via buildroot wrote:
>> From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
>>
>> This release contains security fixes (mostly sanitizing, safely
>> loading, or otherwise validating various values), as well as fixes for
>> cross-building an initrd. Most helper tools are now installed to
>> bindir (for Buildroot: $(HOST_DIR)/bin), so host tools can be used
>> automatically. Busybox is now supported as an alternative to coreutils
>> and bash. Please see the upstream release notes for all changes [1].
>>
>> Remove the merged-usr workaround, fixed upstream [2].
>>
>> The dracutbasedir variable is automatically derived from the install
>> location now [3], and dracut-install is searched in PATH [4]. With
>> that overriding dracutbasedir and DRACUT_INSTALL is no longer
>> necessary.
>>
>> Add patches to fix use of DRACUT_INSTALL_PATH [5], so the target PATH
>> is correctly used to find executables to install.
> 
>  From what I understand these don't fix problems introduced by the 112 - 
>  > 113 branch, so they shouldn't be part of the version bump.

s/branch/bump/

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

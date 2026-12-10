Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A00606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 19:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Xxt+INyD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E323D820B1;
	Thu, 10 Dec 2026 19:56:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FfHHJewv6PEF; Thu, 10 Dec 2026 19:56:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E684381FB8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796932614;
	b=W4hbbWFpIMtl/uaLYnoIKB5cvBkZAz8aBS2NMLcs2Zt0ztAFIi1AJDDNDUHvLWuYOxWd
	 9clc6awpKQB1QvFILcl3GVuP0ArD77gqq6F2pInL8ZNHceq5gYJO+q4W9a7tR1MF7lSvA
	 oDLtjCf0Qmpwmj1FSd7z7vgchCDAp5s8avWXN2nzuE6uxaaOtJsPmMTgCtNrm6E7bb1Mv
	 SNHpA9fIsidY6I6Deqzj4aYSbTrvNwakkHhjtIV0V18sOVOExR+O5BYbi4KNx0q8SzD7H
	 URSm8IIV5LIDma6wxS/wvOe/M9H6ed6EYlyb0TDHskVSNRGs+q7bRgIQhYZsgGKUTrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932614;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=+BCrIepzpP6jDd7eqmjT/Y12+WS3XLG10BughNM5Fkc=;
	b=LRaCaIkk82f8/ex4TTanpuWTSnw0R8Ye5qvdnkuPIqvAZKwK+k4x2vQVIzsvuvHw3EAU
	 VCU57+4rQZWfYas61CsnjLPUj8STcWZbue1S34CNWfvu3+u2w8mkuAxMLrDHbvnmiSYnj
	 SqD2dvm+xisWkfc8PMCTsdd3E0kB9KvVQ4piZ3zLMS7YPaTRp1B+rs9PpKtcL5Ji+WBqm
	 ZtEyJ3iIDYnCV8gqEsmj9ManopvEcvFi2FI3pVrOuwbvd1O5TCFjUez2VOuH8wKVnUjUs
	 zSjQ4pMQPDlBMRkBmIwAz6YWT5FZdcCOv1Rwe8PEqUGz9jvVrxmfMZxTIWuKbQxfAhA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796932614;
	bh=+BCrIepzpP6jDd7eqmjT/Y12+WS3XLG10BughNM5Fkc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Xxt+INyDooPH5KuEkcf5JmNxbZ2jq4od9yiT0x3SZGVcFJuKuTYcHwm8HbXBH0knN
	 gjTT6Y/hIrQNwiNymQulP03TAKmKzGtzIGlt5PjsBCtxr9bmT86K9wtlW5DwSGP/Sw
	 muLDXYXxcLpp4vabDq/ZbnPzs0IJMhhS2crxm0C+ymlmXfufIDXV7zDfWOpKJTFOgY
	 in9LOYTRs/hIjEiF4DgkDeI2n/jof7g0NnRLiCOPaOlZlgzjd3uZZANfrPKkaMOA9Q
	 DiD+43SS5YOZovIOyHeKbdClbjNKj7tkaHsfi56w5Wcu/UCAlgBilFMywZxpSAsOpY
	 bTO7dPbbimmHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E684381FB8;
	Thu, 10 Dec 2026 19:56:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 900D536A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:56:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 755284018C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:56:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aToUgpe8qh8w for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 19:56:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E371640105
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E371640105
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:56:50 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 5A3C413F879;
 Thu, 10 Dec 2026 20:56:47 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 10 Dec 2026 20:56:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:56:47 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210153441.4119161-1-giulio.benetti@benettiengineering.com>
References: <20261210153441.4119161-1-giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <983e30736e3f7c00db88336659f0b811@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/vim: security bump to v9.2.1509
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 16:34, Giulio Benetti wrote:
> It fixes the following vulnerabilities (no CVE IDs assigned yet):
> 
> - GHSA-r77m-8m55-rpr6 (fixed in 9.2.1011)
> - GHSA-vfc7-mhvm-gjp8 (fixed in 9.2.1013)
> - GHSA-cvc5-p4x9-3f9f (fixed in 9.2.1014)
> - GHSA-x9jf-rjm6-vxqh (fixed in 9.2.1090)
> - GHSA-4xgr-vqh2-xfx8 (fixed in 9.2.1177)
> - GHSA-x2w5-pj55-7hpc (fixed in 9.2.1178)
> - GHSA-4vf6-278g-hq7j (fixed in 9.2.1201)
> - GHSA-p99j-mfjp-r4cg (fixed in 9.2.1308)
> - GHSA-26qr-jvfj-hcwm (fixed in 9.2.1309)
> - GHSA-pp46-p33v-78rf (fixed in 9.2.1342)
> - GHSA-cgcr-vx5v-wf6q (fixed in 9.2.1346)
> - GHSA-j6wv-2276-36jq (fixed in 9.2.1352)
> 
> See: https://github.com/vim/vim/security/advisories
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

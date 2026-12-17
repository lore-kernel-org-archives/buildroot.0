Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46459606A690
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 23:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cMuIRLad
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14E7740D45;
	Thu, 17 Dec 2026 23:52:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GwIZmlOoaFDB; Thu, 17 Dec 2026 23:52:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5418F40CF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797551578;
	b=HEPi/aUm+AVLFbcZ1DwsqrVqHfpOVXvAgPotecOjlE3Pm+kjnBsTmwvz6YY8qNuS7aSV
	 Ni/dW3TCIRWyJDoVhHOA0btEi3yaY0wl96c/e0Q/ibyYLGMPYT462TAikYk1thxqbNpWI
	 kVioMsLE26PjlKnOZsbW9vGo+RKwM7evMF3wlCpdrwlkJ5DKy+6veO5PhdbyCr2w8Fvbc
	 W65Xte9eU4JukTjaHQ3cV8aMZ/9Bi2aT6U723e1vTA7xBZ0yDic9TynZYPRdYzR14D69T
	 1X5HVyBBFxdDwOMI96vihW+lkaXtwVifTl179qkfgikECiBWvIEcvQPVaDQ+PLgdORA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797551578;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ORUODoSbfGAEDAFLO5dFBaanjlugluv+T+Xt3yG1/gQ=;
	b=FBxJtOB0L8k+zaBmUFt+8RBP61iynlIwcqB86n+rf+U3eYqORJezP7XACql4WU19tI6y
	 hCgR103I3Mk4ARy17vo6ciLF3aR9W+YAX2c3TLuMOm1/5s+gtQx7Pect+cL7FyBNFdmVc
	 b9a0KygLQkOmDwZ8RFfdPOL7OzHzl3WWT5O+4JlNM9WYkkoM8hwibnVnwVz7/51Q5HFBw
	 isxr2jjscFMieWCJ5U89fJPxpYpbFkPSmT7rs9O6OR/CRQtfa3xkmTpBqPsd88/UHyBO0
	 eughg3TDvw0lgJ0J2t7dDGP2UGJia/xgxSL/wtmFYjL3Q5z3Ye5AneNjOiAksP50v5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797551578;
	bh=ORUODoSbfGAEDAFLO5dFBaanjlugluv+T+Xt3yG1/gQ=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cMuIRLadXaC1lqd+pOOBecXguupGIp1/BlWiTc7E7w1qrGPqKoxWxL2Gxei/rrOXR
	 cSmiWQkYBCCRShDMXycJNrpsO5d1AkVI1bPLKIhhiEoVfxP/s6xhQSup6QeZv5vzm/
	 netQt5OeRxxvhfBuF36QibAC11fxL5fKCbBl9bF8uQP5rlAmL0tC+HKEc0ZTBy56Vt
	 qhcd7sWEo+mOQRQouqbwP3UeHFltN+CapbqebyyM4QxYmx02hFbTNr2xffv8TpolrZ
	 7ofDpKvWbRgNTkviwBHLXJ73IQeunbferLmSyvH2T6epjx48eDrq/1jEUFFKwK9ua3
	 0zyDrev09QRdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5418F40CF9;
	Thu, 17 Dec 2026 23:52:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 24BB8F3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:52:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 163E440286
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:52:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yhZAOd2Wz2Ce for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 23:52:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1B53E400F8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1B53E400F8
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:52:56 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id CC0212C856E7;
 Fri, 18 Dec 2026 00:52:53 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Marek Belisko <marek.belisko@open-nandra.com>
Date: Fri, 18 Dec 2026 00:52:44 +0100
Message-ID: <20261217235245.1272980-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217144557.467444-1-giulio.benetti@benettiengineering.com>
References: <20261217144557.467444-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/udisks: security bump to version
 2.12.1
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 15:45, Giulio Benetti wrote:
> This fixes this CVE:
> CVE-2026-19567:
> https://github.com/storaged-project/udisks/security/advisories/GHSA-8h7h-9hpp-hvhv
>
> Release notes:
> https://github.com/storaged-project/udisks/releases/tag/udisks-2.12.1
>
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A23606A32C
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 10:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gLwEKwp3;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=io8RriLY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 324AE40EF4;
	Wed, 16 Dec 2026 10:04:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zIcDWtzdjXHT; Wed, 16 Dec 2026 10:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4539F40EA1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797415458;
	b=Qa/blstMLe5DxzbCDOkIQjIAv/+DEoXQcJasxhadAbdAacFb/9qVk1TeY7sCIRSy1L89
	 /vaulGwKaGh1PxNhgBxDoaIYx6NH+7psKl/5TbOfuZswxLeSCiNNw0IiG4TMnj6lk3i01
	 I3KpZTqipSFtANueFM2PM7yTuxeBjdsUIbEsYlLKuZPrjRPu1GhrzkLkcZOrZz2EeZnpy
	 rpK0935aadT3fPXD2KakHv4RM10PkBhS+b2xWZX9gPYZt2h23OYdFR417sJ1VRoGM6/gy
	 Dia5I7U2qGLqoXD5k1zyN3h62GyQB9fq92pI6XRuTRGa2gAwy+tbKATWGdr8RH3zZmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797415458;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ov1rxuZjhDSWT6dMs3vfPiTZvTbxjeo3QMLco2wpYqs=;
	b=LNBrGI0CQbzhEubDdwZbPx7vn/cM/NerOw7rBYtyEKE4Uiy79EbgHeFzYuYF1VX5bLEB
	 rMMqbMx2UTLKa+NWITZqu92gJRtYTHZXuQccGqBAAQqx29Bf9a/Urvui5uWuwx5Cwh2Lb
	 8cb3m5V/4sje73uWcCtnPTyeOwfLCHoRRcBWZ6lVc9gO3asG2m4Frr/RsKXY9eETELCHK
	 1Ed4sC9yd7PWpEb8vUVsfCJ8v5hSBzBlYXmi/B1XZ5ctvzViMcy6JY6+NNyu3BHi9ue8x
	 U8eOfpfPaaJhRunXNN3sbITaPBCy50K8O9mWYmZ0fZ0KvfPmnJISVfpretzAxEeF4QA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=io8RriLY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797415458;
	bh=ov1rxuZjhDSWT6dMs3vfPiTZvTbxjeo3QMLco2wpYqs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gLwEKwp3R2Y9pB2jRIfbjrH4GgyILlK6TcT8apZzwo1S8EFWJg/XjgnmvRO72c8wJ
	 Ncw1oHUTUHZ/slkFe4Fy28r0TChTrDXragtdZqBy5IWmMzeY37e0bBgUL0+6foPQ5T
	 X9zoyrMJu0xcGqs95peJLlz4yzAUZmDVie7A75owEsn2igDnhzo1O9kax4YqJBUkHt
	 ++CtIeGMY6jtbwSIjnf15HmmP7I7hdsJQTzQOa8hXIE1wTpamMGkko3GAlOlcqH7wD
	 rVHCyKaYGxslDTHXaKlOUCR3jKnZGVeAGeZmsD/NdDigU7fKjutaJH+ellnsRXplxA
	 GUcWNT87IUJ+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4539F40EA1;
	Wed, 16 Dec 2026 10:04:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6598A2FB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6314140EA1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XY9jkdxuVv9O for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 10:04:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9F4F740C71
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=io8RriLY
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9F4F740C71
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:04:15 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=io8RriLYNzN18asD41Pz26oegODb9K5XvJ5/D0OXyJuFZvdc5WSy38J+BGr3hHE/yHtMfaAI6A46UgJCoXpfOJ7SraGUGRtw3EehMOLilrZGZa7X3DReOB5eYFVULDibSZo6u9vP2amF2f7OSzen/XDNPVy29q+DFMSzFAsCX5QcHZoRUlaxjJxhjyWblWcCnfFKBy+1SO6B/YUFaBptlmW09W4+xZBd3y6SO7qmtcepLMZqdJFHyIQ4UjRMj7+41ak9fvPBdvu4MfyrzNPjnfeYNFdlWoZVAKMmi/6Lu7MZkvPWumJgyDjgF4+Z5w8aJIZ+9EALJC+xzRvQhpzO/g==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=sHlxeDmmICz3dDLMkT9eqvijF5XOHKB9Ggt59rU7R20=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1699020321; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 10:04:09 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdlrj-00000008aWd-38Rm;
 Wed, 16 Dec 2026 11:04:07 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Neal Frager <neal.frager@amd.com>
Cc: <buildroot@buildroot.org>,  <arnout@rnout.be>,
 <luca.ceresoli@bootlin.com>,  <thomas.petazzoni@bootlin.com>,
 <michal.simek@amd.com>,  <ju.o@free.fr>,  <brandon.maier@collins.com>,
 <romain.naour@smile.fr>,  <romain.naour@gmail.com>,
 <ibai.erkiaga-elorza@amd.com>
In-Reply-To: <20261215092107.1194159-2-neal.frager@amd.com> (Neal Frager's
 message of "Tue, 15 Dec 2026 09:21:06 +0000")
References: <20261215092107.1194159-1-neal.frager@amd.com>
 <20261215092107.1194159-2-neal.frager@amd.com>
Date: Wed, 16 Dec 2026 11:04:07 +0100
Message-ID: <87h5gdpmnc.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 2/3] configs/versal2_vek385_defconfig:
 add xilinx-scmi-server package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Neal" == Neal Frager <neal.frager@amd.com> writes:

 > Add xilinx-scmi-server package to the versal2_vek385_defconfig.

I have extended the commit message to explain a bit why this is done and
committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

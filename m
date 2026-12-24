Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF90606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QE4TEiNK;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Bppj7RcW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AC0640BC2;
	Thu, 24 Dec 2026 00:03:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UXlisGFPR5bF; Thu, 24 Dec 2026 00:03:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 18C9D40B61
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070636;
	b=T7VZl/Zv3UVYQ+9+6rGPe51T/q2Q7CbPrVcV3UjRAe8mMbYkbBiLBEIO8944J5zPnh1L
	 rzaHaEU9HhpoL+aMhKigV6qbq4cmdzXxVxbJDH++y3tNuRyE3W0dS6Jb8kq60eQ6CbY6v
	 r6Q6cuajB74VbwqXL5OSX+v5TxSdBGsBWc3BLCV58SNi5ER8Kd5zPw5EdgTDyIm3pITWd
	 dIVo6e18+fgP3NTzi/+vAjI6DrVy42j2/cfK145plcEZBlUaTc+WUkg7TzypifzdJDwPu
	 t1jY4RFRJIUB5ZwAUMsyTOLr1URHYIzULL8nNC6k8gr78//+qW4dDekhbfw4RbHRG0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070636;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=508ff0PfRJ6ey1OzBd2orqks1atoPCLILuwn/vqBg/0=;
	b=AhoPJ9RXJLinUWOJpfNJc5Td+nBc8z7eYRNK1p8tAnbdM2D0EaSCzyCK1O08O7qZKGlg
	 O4tl3oXUO89qMiJ0XZGVdA4NbvqUf6DUG4QIH8fatjW3+T5r5rebYpRPjaF+vEDDbfa8k
	 9Aq5Ior2c1QmO9FklEvjVV9HLPIvWZyTP2TrF+P6ex7fDRvm8TmTPYD5R3oTuuw3wfdp8
	 vnpDTw0Yt57T87UYw6m9KSxYO+kgQ+UZFdaQDTWJy1bmC6RuuIkG2KdkwjnvACXp1Y8sJ
	 1uftBSqPovdEx1l1NM+nHzMAW72WUfmKjQJTxGzhJ59LqDg8ecs2klxFcFY4A5vSgGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070636;
	bh=508ff0PfRJ6ey1OzBd2orqks1atoPCLILuwn/vqBg/0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QE4TEiNKIYi9JyiBSLTz0Cidzyqqg3Mtpza4xR5lcTSHLoTC6RosX4PVDrHsjXG7q
	 sVwVlFsFNLF/DgTt+fzmO5cg4iy1mC65eEJ5FBRyLMzCZDwEJAbfQYMKfZhU4qylpS
	 cZ6QrlQMEgbDV4JZUZXW9ludAsDVlq0HWA9w52NE1Y6ujI2q/jbYRcgr24qQCXARAG
	 70T5slWrlmNDF/YA1JDdQMOeiKbk2aRMwL5HDHVvLUpDxlm29K17HSg2Sxm+THH+nG
	 dggEBWaF4FwSqoE4g8HlOpXluF0JPTecNR1YIfu3a4xWnbAt64cgOwwoSvMKS7G3Pw
	 zqZ7qfHKYQ7pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 18C9D40B61;
	Thu, 24 Dec 2026 00:03:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 47D162A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 39F3C60AB0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kyHG5jcD4Ofy for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:03:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 13DE560B1A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Bppj7RcW
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 13DE560B1A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:52 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJBxT939FSE1gWJCxQ8Ze; Thu, 24 Dec 2026 01:03:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070630; bh=ne0nn0oAQAmG5PoQSxU1a/MGmH8u68hpF8Mt0KmX2bQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Bppj7RcWUUYskqSiAfJ/N68lDOJncxu+o2G4ujcZSfVUwOY7IXxQpdf4lPpwSzSvK
 OGV5urFwpfSvutfdVe2VO3x+ogM7IQ3EJFcpL+C3IzDYYWEG2XPBmOARQ2663ts7aH
 7S+m3/J2UD6zYYaiK5yTOE6rZvx4+o0ESYjvWtRalPnhBXyXJr6i+cUE+wgLK2xgmp
 /cqT6clONkIDF7HBGqa7aAy/WWBMAkcDblKc3V3WyT8lrLHgxf9niDQfgeND/X7vHS
 klxbqJCodJOSUlFygxaCzYndupFGoM4aBCwJpkr45yJT16NJO9XTd3yWiHZvl49f/U
 oaHJ3dL+oYnpA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Matthew Allen <matthew.allen@fleet.space>
Cc: buildroot@buildroot.org
In-Reply-To: <20251029123356.1776894-1-matthew.allen@fleet.space>
References: <20251029123356.1776894-1-matthew.allen@fleet.space>
Message-ID: <179807063050.901642.4461800855163529459@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:03:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIGBtqasR842ICHrLLHKno7OxsSUenHYHECdTaIVZGOhrj5ZB/iHFMYW8t3mlXSeBmpRUM14O/bA4sWXpqC2eSOUByLmmje89UXf33mj0WwPsZXwThXL
 FuxrJLMk52QotuF/CdzZqJytBNo4KktF2DLdkBPV7Aw8e/xT6oaHTzBmzESPlcNfik3hFAQyurQSCoD+sEt0AZZTJj5A9yuLBpCv9WC0eQNEAC0OBn4IvWIJ
 0oOFDg/EIF7x3JkOe145AIt3zVAFXmlZJYonuLfJOws=
Subject: Re: [Buildroot] [PATCH 1/1] boot/uboot: add support for
 u-boot-nand.imx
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matthew,

> +UBOOT_BINS += u-boot-nand.imx
> +UBOOT_MAKE_TARGET += u-boot-nand.imx

This copy applies cleanly. With the new option enabled on master,
printvars showed u-boot-nand.imx in both UBOOT_BINS and
UBOOT_MAKE_TARGET. I also checked that U-Boot 2026.10 has the
corresponding i.MX rule. I did not build a board image.

Could you add a short commit message explaining which board needs this
format and how it differs from u-boot-nand.bin? The body currently
contains only the sign-off.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

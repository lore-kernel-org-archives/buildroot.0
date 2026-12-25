Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6925A606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ByhxKGb6;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=F0Fh5E2D
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7340C4074A;
	Fri, 25 Dec 2026 14:12:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CYN8IvucPJ9n; Fri, 25 Dec 2026 14:12:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AB17E408A2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207921;
	b=tBkUJ9MbIrVN98gITXvAuDv66fRKd56MbiDl/wV66uiwE7zjm/Hge6b6lS/GL6EZRFlx
	 wSMatePJj3rqoNjvSeKufZtqqMOIw883WsfYxEa7Znt7egQBM5+C8pyb2l+yc8P04BXcG
	 I+FND5+xLaddDaet9FZhxW4+mh/DZhZG2uOMdmvewBEkeaSw622oyBhqiv0HODHJsnA5i
	 DYRr5+cN8os22fSdaBueEcA1ILOPOUDqDxMsgjTKJKN3x+3rZXx3ZurWe0bmdgsBWKIQs
	 +7oRIetrOtfWKFqUUeB5zXGmHZ7S/Q0qx/8BQ1hWNQsomMCLrk7+o6cs99h0UnO8VhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207921;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=DVmmta4WuFJtfRompWVy3b60eG29u5tqE/03wZGgwpw=;
	b=j6aVPyTzM5eo06jRD4NkUpeyjOVUmSoOSnIfq8tb6zW33LFrPkuc4YvKg3iVzN4YtGHG
	 biIGN+GCbzX8ynn6owDYV7tYCQZdwrQAoWY4AIcoeJwWojEiMjFygpmI4TzERlIw/D9S2
	 Z/gHbK9G2pCg/8tHYH7p/W54Hb6uz/Qbp2N5rCXU02AmdBguBCuoZ8w3Sxr54wvetkhZe
	 tCeyWrfbi9z1lMOFYy8IV09fZnwv/IkIiQ9xkNWsm4TG86kQY0s1RhKNYkprWFci/0bEH
	 4Ed+IceNS0DkS+zfsh8Dl4uvDxsuLqiSAAd4kODUAArRzL1OTPpQELOk7IhQwwKw/NQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207921;
	bh=DVmmta4WuFJtfRompWVy3b60eG29u5tqE/03wZGgwpw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ByhxKGb6YPVMm0G7aieW9+Jm/MHelVmpb+RuLpd0rOKSgret3Oqt5IpxoQDzLcIIZ
	 vlyVrPXEn1WoQupSe4y6+WfUB5mAVe5iLn8R+lgpHLuukgJyxD7edaKwcbLoV2QALO
	 n0R56Db1Y4IFhPMLL/UMcllaz/KeTLqiRYkMcyVVKMC3fvVUDbY+58Vq560/N/Lsy0
	 7LxWxjxOBVp6gA/LGsa9/FYbiN618YuGz8G3+pYNVifvT8W3cBeJzsZFPGeWdDMk0e
	 5j+bA6JGPmnl2BL208A27HzT2gkNqu0CP58bInrZ+A1VyKXLEIJs2muIDMxPFgGeIp
	 2qbIyyrj6QSqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB17E408A2;
	Fri, 25 Dec 2026 14:12:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D6AB6389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:11:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C89DD80CED
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:11:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dpM32ws53CdH for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:11:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CCDB380CB1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=F0Fh5E2D
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CCDB380CB1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:11:56 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h61RxqjgGLOpzh61RxqqsM; Fri, 25 Dec 2026 15:11:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798207914; bh=wN/JBRkZhO0ulTXNdvRl3gL2ueVy+oFcEBkJ2hSlzu8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=F0Fh5E2DHZHMGT75ZD8Z3Nmv6N81njlc3/XMeTRU7ogIz5wSs56zfws9WT721Mu9a
 XtVihiGAKpHY2+oCJwO3BC6DWKuS6ff8WpT1KNdbupLz9JH5DpMW8AY+PUbEGUfAJ4
 gGyHcI7jZrUCXsGialoIBeXzsB/+KKYy6kuRGQa/iykELzScvOFv/e8PkjXRw60KyD
 ExdgKzlGHInU/3wPm7TECj8QTmoLjzUOO31p93gxAPXjDK23r6gd49ulB0KGvKG2Uh
 fi/f44pJ2Ty4Ke2RFZ7WEMTUvvP2JUJXJEUKJN0dk2/zgFTeDfs7xL2DEUhQ+ja41e
 arUTkBBU/yQSQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 15:11:53 +0100
Message-ID: <179820791367.303543.4078567202819991523@benettiengineering.com>
In-Reply-To: <ay5xjdUTksfW2aBh@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <5239eeb1fa4d7a312a8c732f967bb632cb279449.1798024579.git.giulio.benetti@benettiengineering.com>
 <ay5xjdUTksfW2aBh@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGi5vtidfvafaONbB7uqxl9OcsifLD3V2XRi860e93Ht3bKdryFRwcGCBHOFMsgPpVkh2jM5OjLp5uVYXJfjvIOjqLSwRieY3n1oa5N83hr4UnajD7ZR
 N9sgSDlwR0RUtIXl+ck7sDkS/ySbeSo1qV/N+PX38st/UhomrC4g8x93gNJgDaUXv9wiMTS1+1+io/Xtmp89hQdhPR2X3ffQjr9GcE7E+ol8VlXr716DtuDE
 6n7Jpz6K3Jx9X41lWh+Z7tsiTuFcNiR6PJT7p10rieA=
Subject: Re: [Buildroot] [PATCH 8/9] package/xvisor: fix AArch64 build with
 binutils 2.46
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Thomas,

> Applied to master. I assume the generic system register encoding works
> fine including with old binutils versions?

Yes. I assembled the four mrs/msr instructions with binutils 2.24, 2.26,
2.30, 2.34, 2.38 and 2.44, and the generic encoding gives the same
opcodes as the old register names.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

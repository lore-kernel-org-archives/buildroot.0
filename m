Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B577E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pGOmvI+Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ftak16H1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89E6140AE5;
	Wed, 23 Dec 2026 21:50:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2jlUTXPqFX4S; Wed, 23 Dec 2026 21:50:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AD21A40AEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062601;
	b=V0kLju51Qr3lWv2sbjoNSZ/+9ChPDdC8zalHo37JX8G5u5oE54kmztCPi5mREFkebxS5
	 6sfXa9Ob6jPjBnepr6svtrq41UvnuOBhPUXggP4wlJySl6yS28RM2Hk/I8KwlEu2CP/py
	 RaF/k58AGQm0+GascH/ra0q8AUza9E4hLlWbnbG1s9GRUBOgycLC8+0EfefPjAhv15kay
	 GKpOL9CzOWoFj1VYIb/oPRatjYwibKMB4f5BK571EYHTSJjD2mdzh1qwHvAnMpyXJZL01
	 fhy7NQ5FciVcppHnLyLeUkUgNDaa7+UtDqQeEgWhIACmCR7xLgKgHaF3rilaQIUH97g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1DVbw3rBNvB0Dp7FKzAkwsJwe787PC78ti8Vch+t+ak=;
	b=ENaa0qF99JjCMieFQRKm+4YU+OkACvmPA67ljdaULDwW9I8uZrs3qrN7NaskzJa5/0m1
	 Ik2mhXoYijvS3+pZPz5hwuAQ3XIG6x65p8z4Gg7uJrg1Tkf1O6M4EOW6hFltzTgEuxbID
	 YfcgwEBf4swtUaE0alpgAwvtRTA4r31CA+pUnX1c1LXlTHb0IKB9/TbJVQ3t9PVMIjSh1
	 xEBzURmcqA2v5i55ES8cB0WhmbKTAGUvaxl1611gUpqx8NGQfh6VJBYmf6xNvidc40Kap
	 X3lD4xvqK5Bpe7F++GkG7wWtTPyQ1dfJ23mayz3QJb3M04nZ+3oN+apigDbUZw8ny1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062601;
	bh=1DVbw3rBNvB0Dp7FKzAkwsJwe787PC78ti8Vch+t+ak=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pGOmvI+QBqG2PzqXcWFj3beBwVSWG6Prt8KPB0CUT+b14pkOPTCv4tdm7bTKyhJjD
	 ppqjbK4npDmXYSqP0to8IC+lGK0IM7fbFKFOnlb1Qc1BGej29xTXD5hLp6l5148wmx
	 ITvNzA+MEAWc1u1RzG5jJHCDY+UVZT2yIKbqqsVJh9fyD1awNjGSDdPSA/WZIr6gip
	 Nb1EAIHx0pezRbDaF5hWYfClCBToEcaZxR38JE9WTA8DY2ZKtcfsyGgaPWF+IDCsf4
	 H31pG/J/kc09y12jwL11p1+i17g+smfsgkftfWqF2zhTfLEGGL1bf8Z2dNLg5UfNyP
	 E6yD57LCUJUMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD21A40AEB;
	Wed, 23 Dec 2026 21:50:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0327044E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E4BEB60AB0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XIYX9O_SQtLz for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:49:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D2ABD60AAA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Ftak16H1
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D2ABD60AAA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDXxpeQxkTaPgUDaxQkRL; Wed, 23 Dec 2026 22:49:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062594; bh=SEwCGCEL45Q3s6mou3ZK8gto23x+nNaD5J/VKkvBpGU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Ftak16H1QA8wf2WwJ7Ho+Qu/VxRSvLrSU78wn60hqhBdbep76Xm0OevAraS4BwbFQ
 BSFKMAVVJuAM8B1zTkRWYn5rfd4dQwKpwxE7t86jOhPle19dCBhere1so24bilTnYI
 DBukeTe5fJPmkOhDwGh2BNKC7kKGAsudgF2UFNI9LpNDUwp+LVutCoNqAIMvUkU6YC
 clxeIaQsnvDRD1AzNmrkxkwD2hf7JBAo3A2W/PnxsdmA/AZeQBWBmOMnx3yOue/Oj/
 PWenOPhCVCl54RjLYp3YeIHD3t9LTVft/mKiUtBXIenj7kTgadQZ9SQ6A03uBXLH/o
 JrRUe1/p+zQ8Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Boian Bonev <bbonev@ipacct.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250202201136.4278-1-bbonev@ipacct.com>
References: <20250202201136.4278-1-bbonev@ipacct.com>
Message-ID: <179806259481.1821916.2364107941053853350@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:49:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH90FimQq95lhsi0dMyBZmo15hMSKD7CO0hM+oG78A024JHEDkH1WDZYKwTvgW3ODiSUjMTmYBzS2Tsytp45UyRaKu8eKc4JW3JPLktky3YoYlH6Ms60
 4RnsVsh75n3QGbtZoW4qH286mFixELQvLfoNsA36N4+fX9c3IFAqcdtUinSBTArcl+KJFZepTgCAkXuRTCd+CQ/zKokSi3abEWAxZX8DrahYQ7F6PDaVftNr
 u5knN+5aU7c6l1JzM7a6/5EqYn5vJdQ4QKunJbLtmAY=
Subject: Re: [Buildroot] [PATCH] Add package bpfmon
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

Hi Boian,

> +define BPFMON_INSTALL_TARGET_CMDS
> +	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DESTDIR="$(TARGET_DIR)" install

After working around the yascreen install failure, I hit a second one
here with the ARMv7 glibc toolchain. Makefile:86 runs the host strip on
target/sbin/bpfmon. The tools passed to the build invocation do not
carry over to this separate make install.

I retried with STRIP=true and installation completed. Please pass
STRIP=true at install time and set PREFIX=/usr so the manual lands in
/usr/share/man instead of /share/man. Please use "package/bpfmon: new
package" as the subject.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

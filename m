Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F38B606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rLw2OyqB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UrcIGif0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59AE26070D;
	Wed, 23 Dec 2026 08:56:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4hGNzB26Uuje; Wed, 23 Dec 2026 08:56:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 726E560ABC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016184;
	b=PVca5qfH9w2EpX93J08qUTzMSwthvHbvxQpzUZKyfcPA+kbJ0jWl5lTCs0nOlte0/6+B
	 8UAKLyzdYMXocYqRTPKcps+qDDeXHWsKhSR2eVk3gZ0IiLD4J8QPru4KjV8RkWNzfte7g
	 jWnlj4ettFcUwQspCg8ih2MJRDHwsZwC6JkrFsC6dYFuUqt815WGXwtd6xx4xLrExGQdI
	 dFSGOo+iwNT6sC9O3eTTewJsdPnTQUOnY+lBsoi4Bydij+LrZKGHoqZpCQ742B0Ldz6K2
	 8ldG2RGvp/nLwbIKrCDZ01QuCdY9N++7LotbCEmcyL3g0DQF5qg0f3AMFsDocZumPcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016184;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pVuUc/IRqgZpA9nFS57/YdaneIGGZ5BOqOyzF/zNcso=;
	b=QpY0cTmca2KUILNhR7XGuEvoNKUVT0ykgkG2DkFTT8qbq5Jb2vDFEtljPVbaTSJx1MJm
	 umNLTr7oLtDzraeZ9aOILqg4iEn5ATpitpCUqlUdJr503+L7iB/kY13jtcCpPPVlrfYF8
	 YzJzG9tLQR5uoafYF4/EXhY0rkdLmTOUn1ufHFtyfH6DejCTQhwLzmjp+8TxIR/KHAoNy
	 yfOaVuxN9WowTxgKA4aP1BgcM8e/jJO2mZyhsX4EOUpuqRUeONFfVkYW5ffRJC/RZ8HS1
	 5egYi+g2gZG69vTSB4WgxQVHP9cmEEuLcdDZwEd2RORJeZMXgUnluOSfcOrMlTyiN8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UrcIGif0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016184;
	bh=pVuUc/IRqgZpA9nFS57/YdaneIGGZ5BOqOyzF/zNcso=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rLw2OyqB5I09xq1lLk3Ua1V0z5fu2Ja/cV/uDKKJAb3wMj60ylQitDqBj6zj1vPRH
	 e0vIweKed5al0zq3P7zC9cYheYXyKhu+ZYJrPocUdC/Yrl3RNFexLk/lU0UTiq4DuR
	 CbhpHFa5Au9Ib84f4bddW1K0SNaJB1Na6CujIqHbSB+l9X7nBEBamwZ478zaC6YB/3
	 qKLVwqnHxHRLurRr1PvvuiMcBs92H53xo4G+pkUpmClPZNY6uE1mvIfG5VpIMugbz6
	 nWwmuLT2cLt10nUxow7zBnI9dwPQNQhJyaPOS1zCzrzqChdgc+LmvMl7N4Vxrs+9AS
	 vfB8iEoKJ4i3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 726E560ABC;
	Wed, 23 Dec 2026 08:56:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AEDC42F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 94E6760AC3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UKE-A7qQP5Q0 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C57B6070D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UrcIGif0
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9C57B6070D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:19 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8vx4XJh6VShgI8vxh8dy; Wed, 23 Dec 2026 09:56:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016177; bh=OWuaVAEbWAVImOo2ASCB/VjT43FJrYhoM9BgY1VOw20=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UrcIGif0FWSiAJXdJUKCTPsA08Gs0TzauvJAE8dkb8oRmfzu8qvv+CvGYdWDNDnzx
 ys8wUJNbM9asDylk5RXEjcCktcD3zqE4H12Gek8hkvC2WKXiGPjroe1sv8S9NYNSFj
 34gEixPq3eN4DtGyoQmhfGAPpdktMry+5AMaQI5hcoedo+205sjFAdTGA6TTkqhM4c
 9jRhQKFYNUSX0g7OsbLH6E4o8lPnwiVvYTzqlXra2z6hx633LCp5OQ25geNbvMG5gf
 ixLiiLStZnA6AfNPw9OarjN5W4ZvaDUMqCo8mgDI+KIcmLPWNKER52RZO6+58OiCp/
 shJCTsvyhAWPQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: jeanmichel.hautbois@yoseli.org
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:16 +0100
Message-ID: <179801602291.3730859.179196705749775021@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260607130219.1350128-5-jeanmichel.hautbois@yoseli.org>
References: <20260424132326.825570-1-jeanmichel.hautbois@yoseli.org>
 <20260607130219.1350128-5-jeanmichel.hautbois@yoseli.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfA0ihceB4GY7/deNjhErEDAyxK+imzCWVOdACTghk5YBYgOhudBOpA1wW2cy+LR8y89AVwy6/JNaPZWf8wozJ4tEm2kY/DADO5PaXwo0lIWj7SCvUXeu
 SYySI+fRGJfdNMC176TL4fY9exnw8+6d0RkaqJr5v090ceE3xAwrp9VEGYXqcG/Dh3/M7iqCYFri3Q72n/q83rGh2lYlYvttsfBVjPTAHU8iFK91EoMKhopy
 uElwr28/zSpLMvnXnPfRpd0sCKA9jfBFl/uGVV+DlEM=
Subject: Re: [Buildroot] [PATCH v2 4/8] package/Makefile.in: use 32-bit jump
 table offsets on m68k ColdFire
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jean-Michel,

> +TARGET_CFLAGS += -mlong-jump-table-offsets
> +TARGET_CXXFLAGS += -mlong-jump-table-offsets

TARGET_CXXFLAGS is defined recursively as $(TARGET_CFLAGS) in
package/Makefile.in. I checked printvars for both 5208 and 54418 and the
new option appears twice in TARGET_CXXFLAGS. Please keep only the
TARGET_CFLAGS addition. I also compiled a small C file with this option
for both CPU settings.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

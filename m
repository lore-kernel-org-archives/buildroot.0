Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F218B606A322
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PlpOoclZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AgfG/aFy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C878C606FA;
	Sun,  6 Dec 2026 15:19:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3j9BbHPGbIpm; Sun,  6 Dec 2026 15:19:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B50E606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570369;
	b=hvlu+AVsD77MC0wtU5WrO6DTsbuRSrgpb+LH3i7UEtPYQ+D7Fod5gcFKtt/OborwII9m
	 bvRnf/WIajwZyIvK4dfF0N94VmZP6ycL6bQ8le4VtAAbrz7i/QrSXUuQOresUdkcBpGVU
	 E5XObxTPYE3rP8A+CK5R+028I35376GUyk/BiYOHStWcxv8phhFQFcQBHihw2IWekMELX
	 PpMqwqo19MOcQtNA4gzl6iPXrK/dexIyWAA97xZya5P+9MHVXjNm73kMDzGmbWxi5jwOT
	 9ihD8UMGVo8cmJ8WvR5u2tyiEvweddweOgzAfB2+yQszwDoE6WwiXqKufqY8nTSKbFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570369;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=PI2lb9Ngnxyf6zMnNL5Ga9kgrEbw1FjwPwUrR8+gI0g=;
	b=QrUlYWKYRQsZpsn3E0Vhu3WIlKjKf0CR2LFHS/Cs0IhTSjBSXi4gB4s7FCFpt4LCKKSO
	 fXiVttCDKfTM25ylkwTjoepcWcbbZZzf4H7kJZ7OeWyyRb6wQpECo1/Y06IBJfqJ/4kUD
	 Fctq0AsR08XinoxkLfieLiegsb66t+KVCMQsJ5kmF2/LrbIkcvMJLJo7fbuD87WFsj6Q+
	 bS7z1PxGsNI5fUXueQUPTMuHkJnR4Ph+YUm52SGNKxxyFfMT2D8GEH90STEqJ+krDWIxZ
	 zuJ26g6uWh7FXwzSvuajwNMzayPJJN5BOgmYXz2uk4JKW7e72elGufUwxLbCkgoXitQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570369;
	bh=PI2lb9Ngnxyf6zMnNL5Ga9kgrEbw1FjwPwUrR8+gI0g=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=PlpOoclZi6oFKcrXE0b9FM2NM3N2Ori2CSV3uOBPYrQwQ/4M+WH2wKL3U8l5ifT9t
	 ff86XmyOYuDlvOnDuqDX1wS2jApoCBC5tgyqFTxDMAgiHsxbmgsmCqPJqFSndGtwgY
	 reT5cOD0wNiw5A5pMVU+b3aWFK33EiXhQEntm2mrjj5NH+rrwODKWHrLaZEoo1j2TL
	 aFY/UG3ceq9+4NyQc88zvcqKbtZlhGjW7gmJuSMMfimDaFk9X2tmWpwCo6OHLmgmm/
	 zdpwB510AixIs24xMxvi6DzZvNsICQKSWRzOfw9mWM1xGYdrOn8/aoEtemZfjTXyeI
	 BZtjjDpzxHRDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B50E606FF;
	Sun,  6 Dec 2026 15:19:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6230F2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5401040695
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wht8uSW8CDTe for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:19:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C0DC8405C5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AgfG/aFy
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C0DC8405C5
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:22 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aE1HxucdqmE5TaE1Ixh98N; Sun, 06 Dec 2026 16:19:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570360; bh=n92rBt0H5r0NiF0K1oLHHHQLqTXMLvii2I51E5kAY28=;
 h=From:To:Subject:Date:MIME-Version;
 b=AgfG/aFyXXEn8aU5ZMs0XF1GW4nxoIchzPcv9IX29Dd+ZgwNeAPG8/6bEUT399tSy
 8KBb7Z5RAJctQ6Fq3nyVz0KyljH7ZmoZFzjBIyt4OA/sEwwL4XvWu6jaQULGRteJFc
 UEy1WodSIUBZBEzXC/cw9kL7A37rGNTy9RBM+jlUYcNnUY5qmjrAuN1+DwVKWn1d7h
 1FsicmgtzsnVlH9HnMEqCjfp+99czdYtrCTErcesO3w80VI7sx9po9aIAzsOPToEYY
 3J2wO7tY5xwSWzSSXH5+rNjNr370R5AyhI3DvUOQ7lGWxzg/3ihi6V4/jYjAf4nGTR
 nkM4JuvMWDuvg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:19:16 +0100
Message-ID: <20261206151919.3238254-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKAl/TGtQdMbla44w7Bg8pA54yPPrIAQ3FlGOtMQxdhh8vQ08QpqZUHQuCYQCiTVI6n8CdZcwIEZoF6zRDC15Xh/T+w0RA4tyZTj+X1BZeeX6klzqhEf
 70byjry72gvj9L8f+T6I3BmApLMNkz2ztGUNK2co4ap8b8Z5tPZZ70j4WAmHDAVxdD5T5jxrKDW8b0NaKlyRDktUyfR6s9tSctWURE9taY9nlsbHE9WXX+Fl
 nsKMla093By5yfUfhXdaA2rI8rNwpkiy5FIAQizw3bKTneNHapgX7zlg0cbeYjnygpa9zJ+gU+qdIOLoIGKclbEbkzscMBkIm2SsZKXGWyvKH9bcZ1utx/KS
 GYGOaoDlKv2N/BMEgWUzlYGk/IsLong0Q1kV5U5iFJlWG7MXcefDJgecz2cbDxNG0jGlvK2WCZd3fHHDtu4yObzD8k1vT+RkUgN98IEJoChivc6tHHm73M+C
 ZPXZ2Fx0oUmyz8fpEu+eGBHofmQ7AL/hqscZ7ntrlIxwym+1MfdyeDYuU155vgBgu5CYWTB1pDiEH231nW/dNpEbtFeqtBxY3zTqHCKFHWAKkUFk9eevV6uI
 P92LAswtFLmQ9ELFcdcwOcBxZT3YW5q9FbAwMo/SlJzSWsyINVVEwQIAXwFRMK0Xm+nivz3lk/TKUk/EZ4sv8o9tnpWvp8jDXp8Xcbg8R6aM+RFOeDtSY7tg
 kzzeBxGk08mT23f5XYHUdX/1Mj+2VmNX6u9Zb/KTlZn12deh0tQErhjJp+9xUown0XFCx1GlZmsw6jHT1+vEAJrA5cfok7lm0RDBP/CIV00phLWp+QEy0CHS
 mAMao9AOBSmJXBXWJlK7nkCFPx4vk2tv5G5IxvWautaIR1uT4VSo5CczVz3yKUcEZPEk4CLuE1ZpfZNtpB41K9u3H2oTG2Ek/xwUuP5y+nh1j1P0MSiYFAqv
 AzF19JGr53SP72cy9aMp2CpuytF5YtgEnR8cQqSVTzelizyEQHJQ8QJwM50Fpd0n2W+RLG3axJFnRQGtqMgW5VnejC3Jn5dHSTL+OUaguRStCA+dzRjL+kMR
 j9a8L/5tmSLV4M5a/tORTJN/VKGJ8OUNaj2a6FMFxwU7h4/vBlawp3eIXM0qgP2RcqT6lldyUgSyIMkxuFHced9O6grD9fJ7zaGPgGhDPcZbbjFsSYnudMSP
Subject: [Buildroot] [PATCH 42/45] docs/manual: use the long genimage
 partition type shortcuts
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Alexey Brodkin <alexey.brodkin@synopsys.com>,
 Jan Havran <havran.jan@email.cz>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Gero Schwaericke <gero.schwaericke@posteo.de>,
 Romain Naour <romain.naour@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Bert Outtier <outtierbert@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marleen Vos <marleen.vos@mind.be>,
 David Lechner <david@lechnology.com>,
 =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>,
 Damien Le Moal <dlemoal@kernel.org>, Ludwig Kormann <ludwig.kormann@ict42.de>,
 Pierre-Jean Texier <texier.pj2@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Lothar Felten <lothar.felten@gmail.com>, Dick Olsson <hi@senzilla.io>,
 Dagg Stompler <daggs@gmx.com>, Martin Bark <martin@barkynet.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check-package now warns about the single letter shortcuts of
partition-type-uuid, and all the genimage.cfg files have been converted to
the long form, so update the examples of the manual accordingly: uefi
instead of U, and linux instead of L.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 docs/manual/writing-rules.adoc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/docs/manual/writing-rules.adoc b/docs/manual/writing-rules.adoc
index 1e3e9e1c9f..a992a7705c 100644
--- a/docs/manual/writing-rules.adoc
+++ b/docs/manual/writing-rules.adoc
@@ -213,14 +213,14 @@ image sdimage.img {
   supported by _genimage_, the full GUID must be written in lower-case letters.
   Some common shortcuts are as follows:
 
-** +U+ for the EFI System Partition (expanded to
+** +uefi+ for the EFI System Partition (expanded to
    +c12a7328-f81f-11d2-ba4b-00a0c93ec93b+ by _genimage_).
 
 ** +root-\{arch\}+ for the root filesystem partition, where +\{arch\}+ is the
    system architecture (for example +root-x86+, +root-x86-64+, +root-arm+, or
    +root-arm64+).
 
-** +L+ for other Linux filesystem partitions (expanded to
+** +linux+ for other Linux filesystem partitions (expanded to
    +0fc63daf-8483-4772-8e79-3d69d8477de4+ by _genimage_).
 
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

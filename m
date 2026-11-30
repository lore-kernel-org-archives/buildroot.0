Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20467606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 12:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k6LC0GF+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Oix283E3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E76DB80A83;
	Mon, 30 Nov 2026 12:04:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PGnnsYI5xriA; Mon, 30 Nov 2026 12:04:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 084DF80986
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796040242;
	b=l9IltdbPJf5D4bx7kvJ1zYjGGA5aXFqvPloRqFiWjTTefcnsHzPILQkf3A9m8MSZLvEL
	 yfqbQ83tflbwCByD273Hjdmot/cu11jylKyA2vJ40TMQHhwzglZd3qh3J0MI9B0N0Tnxf
	 zy4yBJX0nJusa3FEmoYnIKqsvAcVxwL8y+W4wtFAOv/S3aJPVaCRLkk3NMTCKQXTdcWIi
	 KDpMsgrljyWJQ3KUH4bErKxMH2LJUZO52g146hvr+AxpGO8SNPPshgAL6aMWcqwVBqJ0i
	 W2FldA/TAT4e+Jjj/eSOFsUgqmWhPOjLPllHtoWDGGvuMdqwl2+FV4ppH6CtlhqCiJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796040242;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=j0f/yVGfOm5xWvKf5tNkMzTsYC/ofu+Ni0T/Jr57elo=;
	b=sXgwSos47RBN5ZECwD40MTNjSapZrN8xPtomj0rEZrR3t1Q7fh+89EPmqLFMyySBE6Y/
	 piyx/UZBQvy/P5Y3+IWcAtYl7kPIig6nivS6EoKEPZ8+EVN5ZjVNE8AsMfj/RDWXqI6Ky
	 iKxZ0nkbyEowe1x3NzIIqXGGfyILlOvbdhDLHFnHkYjvO2krYXyfjlHEd7BDuSwWmWLLH
	 ynrdZbuuBsvHsNuO3fTqvwlphDpUmb7doWvQHKp6327Y8HRYf+auJb2/a1jpVgsOdDQZ9
	 1f7ohXXUn26FXsAy2HRmwjGx2x8OVKXLSDu3G/QeeYa/USOmz2g/2l+2gIQP9TUmehw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796040242;
	bh=j0f/yVGfOm5xWvKf5tNkMzTsYC/ofu+Ni0T/Jr57elo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=k6LC0GF+Oi6ASlpLwKBn22GRdUZv7RrdxpBu9+qfhR+/Vq90hCmz5YWkdOM7Orogp
	 HJdtBChwY6obS9hChMdVYYsntpfQqKKjup+zFn26nNLH1xtfgFL2y9lUZrzOrrZiKp
	 3AXcAj4l9g3jE+6Zf+EinfQVknMOCJ2WEBPYAww6rcDINnz4L5yR2+WMXMD4vgJpok
	 Aaya8ERWXEDCg56Xn3IdAGxfQgUBScKaGIsYcoXWYACSdRF1jzW/h40ioPY1/94dx3
	 1mswjUXnWQQxkmwQ+FcMmPhi2WHR9S5kpI0LMaH6FvDb/fiiTTicfim0RPkKbKju5K
	 9EarNdx08g7Uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 084DF80986;
	Mon, 30 Nov 2026 12:04:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D721D1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2E18B40677
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qGPeTLGZ6TA8 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 12:04:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CD9BF4060E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Oix283E3
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CD9BF4060E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:03:59 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c5118deebcfso1557506866b.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 04:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796040237; x=1796645037; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Oc0eKRs/JXV0zvH7PPe9jU33jdwo6nCSXJl04MXO+ac=;
 b=Oix283E3D8ltQiJWzFAmDE89YEjtcAqDKNxGaGSKiDCvCuM/n+iTtmAhODM6jZlxNA
 NF/YZOfnLhjPMJNKyEZP22JIvNeICn7gmPsd/eipbsm/j0+4EqwRT6jEtOSqxmxKcFid
 PGQ9i4R3hTdCeEfSsDkxGSAPGlSrINaY/1uNzCk2aiWPnf7gMcOXTXHoDM9hGCa8OsDW
 Zd9flFOvgzBeCy3i1e3mr9PqZYR1QzpDRXRNE5Mvnf2t52wsqj2b/qUXpzuNL2KFVHID
 vMLqVu52nRo5i/VuMdi9FB0H0BaKt9TZ+utjLY/FFNFg8Cyqd1Seitj3qCvvV5xfbOeU
 VTsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796040237; x=1796645037;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Oc0eKRs/JXV0zvH7PPe9jU33jdwo6nCSXJl04MXO+ac=;
 b=0Yw7A65FGgztL3ANRpk+TTIZzmleurqlsSnvIP3wvkTxasEJfHtnigcmQfcG/om16Z
 H/WX0dGbRt8Qm64urW47FG/BPn+3YDyCfO+g//ieRj18I//GjXnjo49U2eFti3pCBAro
 3R7R/UNBDgNcs4JYTZjK4S3Ku1ZltLCJfpWNQ7uUCMGyWdkcxNvhVilLsQBUJGbaXpzv
 JmtYaoJO+lBZa+R8XwelxBSEcgq9F4s0ucBvyr4yXMWkW5jYfAIBB4dZQuSiP746nwIQ
 Tjnagk7Ejr4XSZWvNI9Oiq+qnplfTlFJV8lPFZduJv/z23OPTbCf5mzUDmAENCf9gPbf
 E2/Q==
X-Gm-Message-State: APuU4Z/TUCXxnF0G2c7mNpn6NfcC9MvKxxN8xx9LXzD6zPG7d3eHUe70
 9dcf9qxc4EN0/AEuSSEoG4Q2qms7vWPNenEQsMxfToPYIyH04ZG3F+cPvYOF1Q==
X-Gm-Gg: AZFdTZexPHHenfv+dVppJjxB00yDY3mMhsiaFyHUywH6qIMrLeGWj7lA6tM4HUpL2l4
 f7r8WDN6/oXY7oP0FrIVa0c2WpG8myinrJDcGLZzss4Gmmfrk+isq2tZHA1T9jiVnfLmzCx5uPm
 XtmCU5/pcuy2Zdkaa+i8gIx9dvLfwKwCgWemGbZ1DaHGmbOkMFGc0B3DM5q9Iiifd+3g33QLbuB
 UIPyvsNqiEGQaaZFUWNdi98Gprzva0sWN15m0gIZAFHJT/bKK80KsVek57axwd7LJNC1m3SXFL0
 6E638vZ6hL25CsTxp/Lf+zIASySuxnn3oBKv885eJMN6ONNR+nGNdR6KX/GAxdLs/g/VMo0u+/W
 LUI8l50eTydnGcFeWttfTOE19K/Oxd5+Nuz2Ao5DUZe/NpzlfVNt9CYfhS54wF0UxUn1G9gFtjc
 dRN/cgh7Rq7zAZtR2LimRz45wymJXAXWf0RcIekZn6giNZr6hZo9Q/XrVhQbB46tVvWVwMfQeTR
 SILCCrOgsRrjpY0zWFnQ6uIpPDKkRRsJAkRfg9aVytNs9rmgU8Pj8j3DsYbShV7bsPBCs/CU2aF
 ToP1oWCAwSgQJCxHU3Gsd/vmnB9nx1gYdVr7JzjIPPkNr+KvF9dEDJRDMbDcf60jynrKX+Xkj9X
 rn8RftX3+
X-Received: by 2002:a17:906:d104:b0:c36:179b:6d68 with SMTP id
 a640c23a62f3a-c513aad019cmr1792447966b.24.1796040237123; 
 Mon, 30 Nov 2026 04:03:57 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aea8063sm1140139566b.45.2026.11.30.04.03.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 04:03:56 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 13:03:51 +0100
Message-Id: <20261130120355.2640326-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 0/4] package/mtd: fix build issues of
 mtd-utils 2.3.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Brandon Maier <brandon.maier@collins.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the bump to 2.3.1, test-pkg shows several build failures of the
UBIFS utils and ubihealthd. This series fixes them, each with a patch
sent to linux-mtd:

1. uClibc-ng: __unused, defined as a macro by mtd-utils, clashes with a
   member of uClibc-ng's FILE structure.
2. noMMU: -rdynamic is not supported by FLAT toolchains.
3. gcc < 7: __LONG_WIDTH__ is not predefined.
4. glibc < 2.25: ubihealthd needs <sys/random.h>. This one is older and
   affects all maintained branches.

Patches 1-3 were sent individually before and are unchanged except for
the autobuilder link in patch 1. They depend on each other only through
the package patch numbering.

With the series, test-pkg builds mtd with mkfs.ubifs, fsck.ubifs and
ubihealthd on all six default toolchains.

Yegor Yefremov (4):
  package/mtd: fix mkfs.ubifs/fsck.ubifs build with uClibc-ng
  package/mtd: fix mkfs.ubifs/fsck.ubifs build on noMMU
  package/mtd: fix mkfs.ubifs/fsck.ubifs build with gcc < 7
  package/mtd: fix ubihealthd build with glibc < 2.25

 ...s-rename-__unused-to-__always_unused.patch | 847 ++++++++++++++++++
 ...-link-with-rdynamic-if-the-linker-su.patch |  54 ++
 ...s-utils-don-t-rely-on-__LONG_WIDTH__.patch |  40 +
 ...d-fall-back-to-the-getrandom-syscall.patch |  60 ++
 package/mtd/mtd.mk                            |   2 +
 5 files changed, 1003 insertions(+)
 create mode 100644 package/mtd/0002-ubifs-utils-rename-__unused-to-__always_unused.patch
 create mode 100644 package/mtd/0003-ubifs-utils-only-link-with-rdynamic-if-the-linker-su.patch
 create mode 100644 package/mtd/0004-ubifs-utils-don-t-rely-on-__LONG_WIDTH__.patch
 create mode 100644 package/mtd/0005-ubihealthd-fall-back-to-the-getrandom-syscall.patch

-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

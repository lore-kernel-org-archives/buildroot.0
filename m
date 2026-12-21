Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A67606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cVKDhEyU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7tcmnq5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56204405B7;
	Mon, 21 Dec 2026 09:17:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PnGUcLdjXL48; Mon, 21 Dec 2026 09:17:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 367A2405B9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844628;
	b=ESEB9PMY5rARKUA8EnpvussfbzKuffTbMOreqEgE6hzizGdQlNvPiOOg2HhPCy8bacJU
	 kpNjyWHJwIFIS1LIKBkGucTgsE9eHuLJMlNMzcmF4MplkjmDnax4wz4ItqfOuC6ZwE2cT
	 DYhj8WWTPFNMQjRL9AbPZ19LRyZnpQbXz8woYDCB1irAUGi4O2ufAv1oAUZd+zyi7QZgh
	 a6jVUxhwhN75DfdU+BXoorGZOPie0EtpMCD5OuJDm1N52gYMug+5baBYjgvZgEl2Da+nw
	 IkW9+IbCFvDMnJkevRg6XqGTxjBIIQi4KsQPlkNngnG3m0bSd67w213LUr0wTLD/DLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844628;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=e3kDCADAwl6J6qZjcqDvI/BYFGMEF3d5xj700xE1+gg=;
	b=ZxEDl8hemGpkKtNwxS1L4EPDU+O+2fLUpb1m6EN2B7ZXjEy5V47m1utl5hTM1GJHe/Xp
	 ZvZy8vZ/f5nEsliDLwbJEV4O2yMBgaqtmEHiQXZjpfLI9eg/pkQJ7Yp24XS51UhR1kpck
	 RUX0okEB4CqSwz8q1TnOwSPTjxF8rzJyLKCmAm7TPnIhUWAyIS5wIS4cm+teaWGFHX3Tj
	 91RVTqyMlQahTkMfLf23+Z0uF9M1vAsTR/bTrLZ8NlBc75lWEcOGlkB0ALBGz1+Mst/fY
	 ZlVVufvva7b2YdMl8bT6xYVbAz0gDvu86lXYHtEem2toSrGqt5b+rFSnOnynkHiTv8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844628;
	bh=e3kDCADAwl6J6qZjcqDvI/BYFGMEF3d5xj700xE1+gg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cVKDhEyUPfMLxoBH4tMtXKlqAqvyeGNnrbxtPd23CLyskWVydZO4CkMxDn+p4RbzR
	 bcJfz8uq1CbXtt5bMP7YqqmMMfa8gIcsGNvg9uh1mExArmsaQd6lzxSCPRt8VZ3uz0
	 b9hengIQNLwlVOXLWEEQdQo1kPUXCWZQR+h+6S0z04Okv7qKmPpEIvHEk5SNUMIEgx
	 nrqtkH9Obi5f8jnFiXeflydire1fIufTJ5TwZCozrKVBWyepneiRxeqDI5ChbwNZ5a
	 2NVXtURw8XKCHy6CUL/2/CN+kKyDz5xQE89sS/jJ2nraC8TyrhU1ZZwD+jFd6Y8Rzo
	 tWAxOLMjI2fXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 367A2405B9;
	Mon, 21 Dec 2026 09:17:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 03F581A6
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0134C80CA2
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rdmu8nBl9oVy for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E429180C8B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=m7tcmnq5
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E429180C8B
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:04 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so39234665e9.1
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844623; x=1798449423; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gv0pbhyFQMSDZBuEx0cKJqB0mC7iVFwhHmAMJaqV23c=;
 b=m7tcmnq5Yfe6zxxYgnwHuj87w6Rgu1dwBMZbWdOsx9VlukQ0OUsc8ASdXydEUnSlZI
 EJxUWGMCmzvrLGMZPEVqyp/fjcZ4ChezFpTwbgvdAGniea5MWg8k+yQCijvDhzrIixsK
 k3aZFwvFe9NUo88uaH9GUmPTLHS8GVMUvIlNkioD2TTsXquRYMyXCaqoNPUSjPMywJto
 EcbSfB6plzsxWlMBZYIeEOMyY5IhFiIH5SYaUxrwMRverl5zSi0T8VmMwuM1DYnx6T57
 aVzBMEyJzk/kv26/tg9d9McKF6vRungJsRoK0FQ3rNlHg2ywYE+uPdmRCC6qvCNFqckP
 4Ynw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844623; x=1798449423;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gv0pbhyFQMSDZBuEx0cKJqB0mC7iVFwhHmAMJaqV23c=;
 b=T8iGxnBPCR6KaN9dngBMXEEhYJaT4QrTVgP7//y8se48NFW0S/txUIFviARrtOnHKp
 l6/ObJEhL6TuSPVMuqmdvhiXziXK4mQwaYMKDVh5MLqAIXIdFalRFa+iU7+wyB4uYeNk
 iw8i5Uu/9zr+sR6nOZ1OZE0e9DL5ZqRWw7mYJHokWlckUsaCzixEO3xotVIsM6xp/K7F
 09/i/r6B9Sp036SBkhy6m3aUakrUZvP4Po7oVbV29FcSULGSfoydag3HGOE7azkP+Pqu
 zsTCbrBqfao76y2WVNl4wRuWNcHvknSo8vPKvha8piE4wgtQPXI+6X5H7Zx+TeXFnsGT
 Lkvg==
X-Gm-Message-State: AB4q+uF+K2l2JG9ygRpmDr/n41gYNoBRLnVDI3s9u7IMQeDSpBCkaXLh
 wPFDk2zfEZjRIDVvJpAIjNYyNXWnAuOE+H7ugSeJOC50DnB73ykoOccDcrw/ug==
X-Gm-Gg: AZFdTZd0yax874cyGM3kdMx1ajZ1uDfMYNkOHdxvCa89kCpSTA3jH9ceZkiDELrm1Kc
 EZ1odCueAP1WXPUIcMLX01kQRV71Xn2MO36qS0NcumjyolzUkJt97OjRwMSP6QLoWvQp4UG5YoI
 3A0//+XU651kPFFr1tgYiWUM2ZvKvD1znt9ZdWkfCXpbLEw1cp03yaDkl1pi+jKUL/XBWn980HM
 QXOIOl+fu4fYyv1tW+TiJMGjveFDB7CrHPAgo23DCzch+Z1V9Z+MOgPbq+my8DGMjGLYDlUHiM/
 S6CB8/4N64YL9XNA68XW0XyEG29Wd049F4PaUUsFffmmk9X5l/m4sCpQtZtIT2CHcjkqCM+mDe5
 7t+soh3oa1H35rfP61VDjbM+Ot1INhZFaSbWaXXOWicUNrHTciaeJ9XdOAUO5kkZ6G0wGyAzTUN
 hSaTmSQAXncC9Tjxw7WMw0fS25709MUPOORfYxPuCDVpkO8aZl0vTdxBwj3MEGIYGdB5EziGME/
 Byp1eFD9LaLbokLy1SYLKAaA2UaFJsBKChaZtmg59eqYlgxQojQUIH24zsUBZZp5kkx3R86o+kE
 +Pljbpp8JT1Ftq2Bb6IV4NyQLGBUL7MX6/96x3NB2Dh34sKfS9DX6nf143Mohsc4FNMvKI1Q4JH
 fyE6PjtUvovVMMjBbN9YZH1E3lSq/Xg==
X-Received: by 2002:a05:600c:6612:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bdb28ca2fcmr100329945e9.22.1797844622521; 
 Mon, 21 Dec 2026 01:17:02 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm98629875e9.1.2026.12.21.01.17.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:02 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:16:48 +0100
Message-ID: <20261221091657.179589-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/8] hare 0.26.3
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This serie bumps hare, its dependencies and its extensions/modules.

see https://harelang.org/blog/2026-12-01-hare-0.26.3-released/

Francois Perrad (8):
  package/qbe: bump to version 1.3
  package/scdoc: bump to version 1.11.5
  package/harec: bump to version 0.26.3
  package/hare: bump to version 0.26.3
  package/hare-ev: bump to version 0.26.3
  package/hare-xml: version 0.26.3
  package/hare-dbus: bump to version
    c4bb7a9222be98ef8b31e24a3ac684a8e9e1582c
  package/hare: fix build with per-package directories

 package/hare-dbus/0001-fix-Makefile.patch     |  6 +--
 .../0002-fix-against-hare-0.26.3.patch        | 41 +++++++++++++++++++
 package/hare-dbus/hare-dbus.hash              |  2 +-
 package/hare-dbus/hare-dbus.mk                |  2 +-
 package/hare-ev/hare-ev.hash                  |  2 +-
 package/hare-ev/hare-ev.mk                    |  2 +-
 package/hare-xml/hare-xml.hash                |  2 +-
 package/hare-xml/hare-xml.mk                  |  2 +-
 package/hare/hare.hash                        |  2 +-
 package/hare/hare.mk                          |  4 +-
 package/harec/harec.hash                      |  2 +-
 package/harec/harec.mk                        |  2 +-
 package/qbe/qbe.hash                          |  4 +-
 package/qbe/qbe.mk                            |  2 +-
 package/scdoc/scdoc.hash                      |  2 +-
 package/scdoc/scdoc.mk                        |  2 +-
 16 files changed, 60 insertions(+), 19 deletions(-)
 create mode 100644 package/hare-dbus/0002-fix-against-hare-0.26.3.patch

-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

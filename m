Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799E5606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FEhOlN0G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BFB940A47;
	Sat,  5 Dec 2026 14:03:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9OanyPIZn8I8; Sat,  5 Dec 2026 14:03:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 71CB5409D2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479403;
	b=G3Uid6ncZJAovhLwocOvoJtJfi87Dr5tzB4J9/qk9RWjqk1E5pFGdYkwYkNE67W3oeML
	 Tb3gS2oFGIvBO5+0KJErSae2BfR/bAfB02JgaTWoIeJfMJQ+8wpGL+yzoTM9CS58LLUZ2
	 Za0yx+h+if7FbiWDHqCvUJsQIXVBtR2+H9WG2idNwklTcOuP6xbkE5iPo8jPLm2SIj6cM
	 V9YlbXKBInm8WzD/Xj/jjK8gpxUStOB7ToTBQcx+OEedE2KEcugxub3Xlu5gpjIcsy3/L
	 oRGiGYyMsZ1y2Kr5ZsuZxdEU0zzNnzpI1tfhkRW9+amBvavdJkudyVSUG9vmW5eN7oA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Rk7ZlfKprwgKbWLxO80jBKtT8ARqcAk/06E64OXifkE=;
	b=lEDmW6f+8OyiK9Bek2rgx+ujjmKs95AoQM/btrEQF62vAwjKfs1Mj3bntulLlMSFj/xm
	 Svtc0kVK3GzmiH7ip84uxuViLJ9PXZqTyUoWtUqJlVukc3AAASGzx7kdTsiSiKQyZO/Pd
	 +kX130caYlBEtXCqJd/Z0a2QpgQ98gqjZq6tXqU1Kg0nT3V4BXpfXr/iSp33GAca45B4V
	 JRUZsLPsCfHze49Lltbp/IOCSpKpjh3f2FW7BEBHSOJ9bfBNdXWL3gj/+QJThz/0oklHb
	 raXRBNyAFbvojzVQ9H8mNFZHqS4byM6m7tldk2Xq/wAxBGc5fit4s9ZgeHVXR6f4LHw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479403;
	bh=Rk7ZlfKprwgKbWLxO80jBKtT8ARqcAk/06E64OXifkE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FEhOlN0GW4MmgzKEZxMuZZgQxTePTKYM7I1Dlp8Vm0yHy2a0rnUaLy3uBgzgV77OR
	 CxV90g5r6DTO1V3beDwh+IhSY8lX5EqdQrCow32gJAn0T+yu495zQlMnhpi4Eh2ayF
	 xBxoBpyMwX4pO+YGdd4kOWCCn6REE7IH9FAQv0mb6opxCIShB7AQWyFfXsx2r47GB2
	 E50LGUSprwDwAingJsKUhv5Y7O8C8yZCNxJRmFYs7OkCmbsozvYLFzBEb2YJzAy+cv
	 L4W3Y5PcPt5uXkQYq1o86uJeKkZtGPjgojVmK0YqlKz5jwHv9Zuys5XuOFgc9GSAYL
	 Ccicbqkc+869w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71CB5409D2;
	Sat,  5 Dec 2026 14:03:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 82BE236A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 806E3400A8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dURB6UMgML3c for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 731084006F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=209.85.221.52
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.221.52;
 helo=mail-wr1-f52.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 731084006F
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:20 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1647626f8f.3
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479398; x=1797084198;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9vDwZPr33+Gea3Qq1+dzXi/QkUnTaCMJnwYQ5NNcbFQ=;
 b=ynxPZ23+cwUyZ3KdSHFvUsRv4adi16Qlsc7U60ai/rHhByimu7axlNn8wcq/WUyowf
 8QbJZOa78Ut2TUCZepCkNeRY4N2D1imgOA+dRDMAOnD+wdAShkt19yCHR13Gznj2ebMi
 MNeXe0glhSA2jIDnUalhBIWCkvzMW0fqYvtcRlIz1wWyHZ0p1TmkFjdtPMh8uNWzJn/A
 vjc/9+0TFXLxkZI3YWzgB4mE80xbHU1h13WEmgba/4YTFN6amGJfDAxlcuEO5i8QUG4I
 Epqm5V8A7closenrCVSzND6ceHENXORMQ3Whto8ydxPEz84inqeHoJ3iQp2sxA8VL8Ye
 x00A==
X-Gm-Message-State: AB4q+uFk5X1mX9dFZW+caGGmRvucplKgx/20xcAp623ej3OGWYm9FacM
 j4IXyYukLqbktwRYvrVxg7oF/D6Fy+RaiPiswuIpC+kBRTD6S4YD2Owelj29n/bD5Da6ZA==
X-Gm-Gg: AZFdTZefKRhA2e3BOKESsx51B8ns9ymlHOIAgkH0DAS/c06xFG1Kj5TqTQZsbGWtRbL
 FI3rgalq6Qyn4WAk3I6IqYcewpDgdCFCuetaN2u1SZ0QdUa3RUkJ9hLZFoCuWn9JZEStV0A7sKc
 K/K0OxHVVmulM4zA91tQk7Ui9Lmqrh3tqf0hf4M/jsEh/sch7rBKAQr94y/C53TUrs1n/Yekz/H
 fMjG5Tvc9/mmb3SiEIhGeEc2wpW0gyh2sqS7nDnEeX75DRQj4RDvxb/x6989Wq++DjEb10/3iEB
 e6x4p9YDpR2NP/vvtHQ/obvXtaD15tUvY0eNrba2qy1te1pY5e4WFpZ35qDalAlfqjK7KqJDWeL
 HsMwzgxWefLX1Nb7oCP60JJ2y1toyXzIG8bnN947zkCeyO+esrsGjaAK4lx3UYC2U2wSWPlLqZN
 K73+OcpXN5LhySKjzH7wFL/5yDUV1927QeyOkfNdOG2fgkjaX/brJmSwJ+gFhXzkGG2TOW0aeAN
 NUnfsde/7nToXzOfE3Ldy1gryS0bmNOH/ST9oP0uhM4rE7cWOOuNdI4Dwm9D/+jBWtZ0+uwRLin
 +kAw99ENF73xZ6kpt1np9SlOvqpJ4STwAXEIxQ3RB+jGkkN8WxGzWt2/0/cXwdEeCvNyjq4rzrz
 UKjo+g0SPV8kgKKCz7I97DIvy7h5EBHXkZt/dDMoDW6w/Xqlhki/LW7q5wlfw6oWQ
X-Received: by 2002:a05:6000:401e:b0:491:d224:aa78 with SMTP id
 ffacd0b85a97d-4d1e9379e42mr10628715f8f.26.1796479398038; 
 Sat, 05 Dec 2026 06:03:18 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:17 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:00 +0100
Message-ID: <20261205140310.2400263-2-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 02/11] package/cairo: bump to version 1.18.6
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release archive:
https://www.cairographics.org/releases/cairo-1.18.6.tar.xz

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 package/cairo/cairo.hash | 4 ++--
 package/cairo/cairo.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/cairo/cairo.hash b/package/cairo/cairo.hash
index 3c66c63f6da..58291c2336b 100644
--- a/package/cairo/cairo.hash
+++ b/package/cairo/cairo.hash
@@ -1,5 +1,5 @@
-# From https://www.cairographics.org/releases/cairo-1.18.4.tar.xz.sha256sum
-sha256  445ed8208a6e4823de1226a74ca319d3600e83f6369f99b14265006599c32ccb  cairo-1.18.4.tar.xz
+# From https://www.cairographics.org/releases/cairo-1.18.6.tar.xz.sha256sum
+sha256  1c767308174337a74694da0f3ec069c271452163a1ef4540964c50c301f157d4  cairo-1.18.6.tar.xz
 
 # Hash for license files:
 sha256  67228a9f7c5f9b67c58f556f1be178f62da4d9e2e6285318d8c74d567255abdf  COPYING
diff --git a/package/cairo/cairo.mk b/package/cairo/cairo.mk
index 0c354c74145..6f7baa339ab 100644
--- a/package/cairo/cairo.mk
+++ b/package/cairo/cairo.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-CAIRO_VERSION = 1.18.4
+CAIRO_VERSION = 1.18.6
 CAIRO_SOURCE = cairo-$(CAIRO_VERSION).tar.xz
 CAIRO_LICENSE = LGPL-2.1 or MPL-1.1 (library)
 CAIRO_LICENSE_FILES = COPYING COPYING-LGPL-2.1 COPYING-MPL-1.1
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

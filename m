Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788F2606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 10:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PHAjfSlj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DETxAIRw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F312606EC;
	Thu, 31 Dec 2026 10:48:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y2j4leSu3oJK; Thu, 31 Dec 2026 10:48:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 542F160639
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798714101;
	b=FLhAgUiZwODccJOhcsAroyxje8j8I1veZOHCw981pfL9sv7xhNlGkE6w7vSw1z6V6s+5
	 HEbISSQSCZf72/FE8sbvr2akAvQdCTeme/NCnyQLdMa0hINWm4vAZPIRR+DH9GjlV4MxJ
	 M8epOlYTiI8wd4x2ftZY3m11AF7kXF+oavxLFVKRkXMPGN3fNJji9hFjiD2wY5nHhYz4G
	 EwOhygGyeQbOk4BzL+MHTbAjhh96aJd6DkoR79kUaMw+Y16DDPc1nud0AQIbj3rFodA5V
	 uSMnsd/O6d5zplml7woA6byQ1KEGi+vXXZXJCfYv6vC9L7n+zNypoyRmQQN3tLkVmcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798714101;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vooo74dmYA+ki3aoJeyT6LO05Hff1zImE6LdaqoL9A0=;
	b=QsFv+8gIxB1XA/xjkfU4NN9y56zH+5IYVi+fe30k0d7OrACICEp+5TynwToTgO/hWz5J
	 qzRSdV9VUxtlWNwG8hTSVdsV2jrblQJngfLUklGfSkqQTIBVx4W41UXghxJOgrl9blaGZ
	 6DHJiivbajLGiYSol6/SYZrltelzFMK0Fz5Cmmgc+lba9hE1aV7+Se8Dg5xgdrRb2/VyS
	 B8SjfTW3UJBQkFwwbhDWOSP4JmFlpPHR0gulF77qBRyjDN0e4j2kvwAmSotFGtlNgs3b7
	 T9n7Bks65dn32BMGnYAWactV0SOV3TVekXMsYgcNKGXCDc+kFlNSekMSM/Z+fqAkjHA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DETxAIRw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798714101;
	bh=vooo74dmYA+ki3aoJeyT6LO05Hff1zImE6LdaqoL9A0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PHAjfSljzhWuAUKNkIlyiq3aLzf/qVnNQhi+4AZzDtKpfJ8R2VwjB1WIdbK21JuH/
	 zm3i/78zUExjW7hvfk7UeDuktlC4mI4i9QfB/sSyhiRUdO/efg5jggjFBPB3av+x7m
	 OIRqnlcT6X5DEylBI/DcumuwFRgNkGQ/F7FrgkiqMIR6gM4UhuY85/RVBFlsX5TZiY
	 hrehC80zBG579SQkBolgIhZcW9fLBe9EOfO8jHTfoonE356umfR1XI6zsmcm5MRtSN
	 H7QqV/tBFvmgu90oajpMJb/RYGv7kN3OyjXvMTHZ2z3oA+l6nL91/Faiq20QTffKMJ
	 G16T9GgUHfPUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 542F160639;
	Thu, 31 Dec 2026 10:48:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F31D7D7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:48:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D96DA60639
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:48:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BwWSz_c61n3B for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 10:48:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DD879606EC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DETxAIRw
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DD879606EC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:48:18 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so71221455e9.3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 02:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798714097; x=1799318897; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8Ze74LjbdFo/x1nKlTp/v/vELrvIHgwN36XYXVHRxss=;
 b=DETxAIRwLM3eYnxmdYEqnXzeNYN+jFwMSG0nH9cwv40Mfg6OUFviZkBjJyBuTJpgFl
 niJc7vxyqsaGxEnynLiZIBya7qB9OT3V6BIxRIKkd/B+dWvMI9HC01LCIdCGPx/uSWzS
 HofzPAIZMaV/RD+9cJpyxwlBTSQ/U399EbRLGwiFIDLHRYjMr9hVYykOPduj/aOV1F7p
 qH9MiPeK1muHtAtpPDzgMXAFhHDU6xSlQUJ6qAySD49jvN1mdfYcPKB23uGhjQrnLnby
 DC9Y0P+yjRktnhUAjfQFwQu5Q1D0E0ixQhr6cyvcFzqNMFiVGNEqbP2Zj4o+4RHgPRok
 9QvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798714097; x=1799318897;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8Ze74LjbdFo/x1nKlTp/v/vELrvIHgwN36XYXVHRxss=;
 b=XQb8aFGALs/MJx4W/YbgRVoe9NAvsP7wyJ5QSuOnYPyEnSn8sCukQkHpS+HWMbnZXK
 Kp9Nt6fR5nGSHPl5Akiz0/Plee+q27TPtAB5Wea51b3QKignyTSMJxecrTR1iNKCJltR
 +1obtyRs2icEnuWX8JJeLvjSuWu+zdXKmhwGVSifiDaA2taJpurTzouIyMY74jGeESKa
 QJQxyw8FCOJPVPeVG+JF9Z0N18pD3LWLbvHOx7HDlLWP0FsCmqwlOIkwREvz3QXiKvVG
 GJjdQHLvZ/hXHCxFqPX9GevAOaXCw8ECjVRBaURc7yJyPJu3hpvpnT0YgQ357d0Co0bm
 TF7Q==
X-Gm-Message-State: AB4q+uFgKuYpEXFMBR4ZNLH5Zk/3TbTzKCyHf7ktGvltXYpF+XurbOdF
 L8y7vA0DsqMg/lhloeH5H5TJPIcg1ytz3nywsDFLTEyLlXMprdqf9zGL6gTwtQ==
X-Gm-Gg: AZFdTZeJg8VGlQHcKJylLroMvamLoh9kDqaIqh1pjRokmeqKkl6EbyuEzNcJ3XW74dP
 OhYg/1CtYr/6p+c7NSH1BA5obYQ49IDE1tFV0Gipic1hCkIkyrhAIlBYHOCZ5ujUSktY0/y1ror
 4jd6CqmZWx7TJbYLPmLuQvfpg+D5DlfnPjZVQrIQ5tUkVamfK0mC297S2hG5k0dG8e1ukGu5WeI
 Z/ri95L/LyMuapfFrEg9wJofkey/QAHsDtRbVlpeUDkk38s7W2w11vswnqtvqiFeQ7V72LlDZJF
 3eTh3tQy5hmQaEXzt76sjnmwkjnSTH+s494WEHzaaqusHr7zosK3G/0xzMUVY+tY+Pq7FlARYqw
 //6jRx5yWtLOoynLpp+RcgYajUy31/VKTX35r8ox0HwU+1aBvuFBptSx3qj+BSTScxarwlFixhY
 C1dgtvX901Sq5HetnsZ1XM/7c5m7Di53aQE7gOtSAMpablBJ7gkz9q5doVqMXlR5omesRSlBJUO
 dR3jrusnarS/+rAqaKBRjE3PgnsFNSyuAsbevWCrmQZFaJeQWEk/2d1RNzqqCVE/5wt6wuB++rW
 8oIAtxg+MSoKobXlN557Ccmx3M7q2o2VB7JlGD5if68NjvJM2/GkvO1o7HskgLCaRteQ+OEL
X-Received: by 2002:a05:600c:c114:b0:4bd:cec4:1357 with SMTP id
 5b1f17b1804b1-4bdcf8dab20mr339495925e9.26.1798714096485; 
 Thu, 31 Dec 2026 02:48:16 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm932725065e9.12.2026.12.31.02.48.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 02:48:16 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Thu, 31 Dec 2026 11:48:14 +0100
Message-ID: <20261231104814.2749024-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] docs/website/news.html: fix the new LTS entries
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The entries added by these two commits have the wrong markup:

  591ef2f096 ("Update news.html and download.html for 2026.08.3")
  23867c4113 ("Update news.html and download.html for 2025.02.21")

They use the markup of the old website: glyphicon icons, which no
longer exist, and a panel without the card classes. On the page
they show with no box and an empty badge.

One of them also has the "timeline" class, which is the class of the
list and not of its items.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
The same markup came back after the previous fix, f65a01ec80
("docs/website/news.html: fix the markup of the LTS entries").
Arnout, do you use a script or a template for these entries?
If so, could you update it?

The live website also needs to be regenerated: it does not have
the previous fix yet.

 docs/website/news.html | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/docs/website/news.html b/docs/website/news.html
index afce154d4f..5b02822efb 100644
--- a/docs/website/news.html
+++ b/docs/website/news.html
@@ -10,11 +10,11 @@
 <ul class="timeline">
 
   <li class="timeline-inverted">
-    <div class="timeline-badge"><i class="glyphicon glyphicon-thumbs-up"></i></div>
-    <div class="timeline-panel">
+    <div class="timeline-badge"><i class="bi bi-hand-thumbs-up-fill text-primary"></i></div>
+    <div class="timeline-panel card card-body">
       <div class="timeline-heading">
 	<h4 class="timeline-title">2026.08.3 released</h4>
-	<p><small class="text-muted"><i class="glyphicon glyphicon-time"></i>17 December 2026</small></p>
+	<p><small class="text-muted"><i class="bi bi-clock text-primary me-1"></i>17 December 2026</small></p>
       </div>
       <div class="timeline-body">
 	<p>The 2026.08.3 bugfix release is out, fixing a number of important /
@@ -28,12 +28,12 @@
     </div>
   </li>
 
-  <li class="timeline">
-    <div class="timeline-badge"><i class="glyphicon glyphicon-thumbs-up"></i></div>
-    <div class="timeline-panel">
+  <li>
+    <div class="timeline-badge"><i class="bi bi-hand-thumbs-up-fill text-primary"></i></div>
+    <div class="timeline-panel card card-body">
       <div class="timeline-heading">
 	<h4 class="timeline-title">2025.02.21 released</h4>
-	<p><small class="text-muted"><i class="glyphicon glyphicon-time"></i>17 December 2026</small></p>
+	<p><small class="text-muted"><i class="bi bi-clock text-primary me-1"></i>17 December 2026</small></p>
       </div>
       <div class="timeline-body">
 	<p>The 2025.02.21 bugfix release is out, fixing a number of important /
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

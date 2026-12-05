Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A4C606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q5gNiJ83
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D834F81102;
	Sat,  5 Dec 2026 14:03:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SsF72DT8BfdH; Sat,  5 Dec 2026 14:03:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 120C0812C6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479406;
	b=iNOv2hioS/FbBOOLV4IAqAciYE31ZX1ZXibl4U0iu6o/abD7zMddYK6iWGivy4q9Vg47
	 F7lbTRL1pGRmvvBi+FBTX3PRk8Mi2khC4AvRsThn7kyyIwbOgdJiitQT+8XHDlaE8ZPOT
	 sMuQrdTY5Mtz3t0N5fJUzHBkyfx+N4CCxEC9w+UCaHyn7/BtYUv1oBd9eceJfW8LvmYd6
	 Nxj3ND/Vq9NDNOuH/dgI/6hi6jyWZvr+G8R7AullJqhNsPCp1oET4h5It76nGaLPMmpOZ
	 TgsTS5M+c1hmrQ3uQ+UxP/cfVKD/CSEYjrdW3z5NgB5wfcHVOo/RRQI+jNi/xAcBlHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=pOGg8V8+FdNhvpvZMk/gBvx+1+oEY1eRAbEggnEcnKw=;
	b=S7ALoeLpxGjPOYosy80if1Q0XMwv5HgkJ57QorVINKRZYQrSv6jaCEkHKE0E0PGXDxYZ
	 Dr9j6lB7XBiJEJt58E3azCmR1YAu2BXpvuvkS1RjHlhUEz3iDlRH0L+lRQ+S6tURhc2Gd
	 Mfu6CZrhXCU4HSnD8s0uLA52JFsmBrRq4ANdwIkWyOFMOtbbbPoL/XZgUcQNS0W6QVX8+
	 rJmVnqMDiL2w/04IHnH0+gFyHFmAsQrBhxwJYL27rT02nYrbj2ez1zqF+culbMEcLuHim
	 33MD6h2EZWUYDFkYnmk93cFIcq96NatgEqZTeFhkKaqyLAad7gI8Y8CsKFTCKLBNn7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479406;
	bh=pOGg8V8+FdNhvpvZMk/gBvx+1+oEY1eRAbEggnEcnKw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q5gNiJ83VxLSx1m0GqHmNeEymzzDh4F9g+01XmRPvU/STlDfTsjLGBK8qIphAY4d9
	 QadcJHdenqO2AoW+jLU+oyepxsQtgl5aYEKZPjCfpiwIXxAGHokOUDroxo0J9uvwMI
	 v5tajJxlI0ZBOM0ZaVBzJ06+JMF+NqG7ZpVTCOQz/SiKlrtFdM24T34z5uWpuS8vd+
	 XOQE/ZcIGsruISF6ouDeSfU0AuroIziRZYEh6Dx/1kI+g+2jKbmvmXWoQwuoAhV/Yp
	 dOoCSnHIuSoNxmd/z2+AoeLbR2W8N3PyV5kZugh568AhgXLEqZCj9b0y7wg8R3C3s+
	 kLDU5+G5sKnNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 120C0812C6;
	Sat,  5 Dec 2026 14:03:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A15536A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 79E4F40985
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xhfhYOOTCcUI for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E919409BF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=209.85.221.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.221.42;
 helo=mail-wr1-f42.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4E919409BF
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:22 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1441378f8f.1
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479401; x=1797084201;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2ikJEQdTJ7t4O2i+a1Iryh0QMH1cjJx4qhNXswOwyPs=;
 b=gXvVZsXVrfTj9/PeIrb6Aw2EUlZ+fAokD663i6CsXA2gwjyzOcBbuR4u79DCveN23v
 YIYJ46O+uYEt709r9wG3s2vCB5m4RNk0Mgj5EQmYwUNfgs58X97qjDG+XSmUlOVaaQii
 QzZWCywroiMUB08IhrCnOFvin1POegUwqpAooxCGpCZy6omBQuufwha4Or2Z+fyC/K90
 Lzi6IJkEF5fcl87/k6DmUnMNKZgzZFnNDZXSjgUZ74+NzKdk5G7TPceAwzoU6aWr4KDS
 sVVXjQAITJykoScdrcgZxj8NaK+LFbefrxN6S5tYiF16Q6MIknHbQK8OIea+oyfQUCa8
 rtig==
X-Gm-Message-State: AB4q+uGH8k+r8+efW2VsEBx0wTiR4RHH7EwP4C0W8xlmuCcF0KRvvWZP
 mvER8va/Y2A9bjDO/I9hQXsDSJrk2AsDgHkVS915IzhL5qw2aPzKn+exbTazp6VMw1ZbcA==
X-Gm-Gg: AZFdTZdFpv92ofKtd/7Rkh8atIhkcb428eBlUajEgL1vE1vquLUj1tB0a1V03n/uPut
 RLUXziePASRDK8pfiNmKkQXeQCo9isdcAqMQR8ZZAzITfhKPJWnJ85dsRDvqhOLg/dirI540iM9
 QsMkw/8PgPCeznfX46hp+0tiN7W/TIt3jNaHDnecVreXGkvnz8tClmgjB9nTLg5LBXh2TmhA22+
 LTlp4/BIuzPNOWBg75WwWB3dTVLaXdguGm4MpHNjeOWJjShF9vcauNxz9MfIH3rqWs3PRKzvnK+
 8mAn+ExB6VpBED7Oggg+GSssJJMsU1OhUfVkvum+7TKJc7fZE2SKfQ4JPuPHQD/zaV+iJa37L+o
 3TQtLoMuGyKjVILJ1hT00FacYiEmHoQNi+fFwjAMaEK1yhJu0neY7pfRnJ05EgU6A4pYJcwGJYX
 fUTDnrt0R2XDpwDhnT/J5Z3LEUTDFFJb4vZTcPRv8CXc6P5wd+sv+BzO1eJx3+jTnCv4u+puFh/
 bWW75CfdKd8wTYujkEGvV33jY9OM9VxaSQSej5FEHPjaA/q0pGpbgN2dJudDtWXClSV1C034taY
 6IYklRAqJ+4c7zbgHrZZwDn3JrtpI8rPHcGfwik4THA2q1hDwqkgKH0F+zMKxfZ/woC3YO08gGw
 o5qImYqlIKGAY7p9kjJdHWgndieHI7bXPymHLRcq5ARypo2VlB2epp9ZclI/Giav1jP6hWfP0AQ
 DSHnbEhvrlZA==
X-Received: by 2002:a5d:5847:0:b0:48e:870:7791 with SMTP id
 ffacd0b85a97d-4d1ea1d5a56mr11247911f8f.26.1796479401080; 
 Sat, 05 Dec 2026 06:03:21 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:20 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:02 +0100
Message-ID: <20261205140310.2400263-4-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 04/11] package/libinput: bump to version
 1.32.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release tag:
https://gitlab.freedesktop.org/libinput/libinput/-/tags/1.32.0

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 package/libinput/libinput.hash | 2 +-
 package/libinput/libinput.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/libinput/libinput.hash b/package/libinput/libinput.hash
index 4ea45ead4d5..64788cc1688 100644
--- a/package/libinput/libinput.hash
+++ b/package/libinput/libinput.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  01414457befc3d1c68a328ebe01eacec8e7077a4ff08e181f5659daf9f50930e  libinput-1.31.3.tar.bz2
+sha256  3a6065c07b118c08d0c7b7b85a265ecb050a8cfc91eeb360890d768a51b4cce9  libinput-1.32.0.tar.bz2
 
 # License files
 sha256  80de50b2022a840db044c56db804ca3565600a692c0714babface587acc6d1b0  COPYING
diff --git a/package/libinput/libinput.mk b/package/libinput/libinput.mk
index bf563a126b2..e0b17de9cbd 100644
--- a/package/libinput/libinput.mk
+++ b/package/libinput/libinput.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBINPUT_VERSION = 1.31.3
+LIBINPUT_VERSION = 1.32.0
 LIBINPUT_SOURCE = libinput-$(LIBINPUT_VERSION).tar.bz2
 LIBINPUT_SITE = https://gitlab.freedesktop.org/libinput/libinput/-/archive/$(LIBINPUT_VERSION)
 LIBINPUT_DEPENDENCIES = host-pkgconf libevdev libudev
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

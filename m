Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046F8606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ht0qvSpB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NYSSvwkA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFB9480C17;
	Sat, 26 Dec 2026 21:13:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hreL7A1RGgcH; Sat, 26 Dec 2026 21:13:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DCA1580AF1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798319601;
	b=ou9x34xlAP3NUr1xrrGPu/o0UaqnA6/TwwBWgEB5KhhUXZIBnX0gbOS8p2YOIgBgGSUK
	 vaUXg0QBzmOxZSGtQkmv55wWqkWZ1QhErmLNctks0MFiVGFBMvehcL59Vsu0IIr8mvsp6
	 Pxsv1FXyry/EiTi4f304iuRnpvVTHbO8aCpfDQT9fUtgsQ1AfuAhAa6scnZhBcr7tTQwN
	 RoVG3w60HN/pQMjArmOOKRpCCbyXeteenYJ1yizTH5NFYI3o6VYQjPGpB3B8FKkbxcTLA
	 TJDMDaMOSH5ekH2aH2YTsJfBo1N8W5h6Ll9yVRQcnO77fphs5jHG4ROUNQ0Ie/fdJpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798319601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5zjZgusn5MbKjunfqKdnA5dUrIXweEHmv8bneKHSP7E=;
	b=TemnMpxFnvSnNGSd62NSs6ITGa7K5IgZnH+uIAnVecJ6XCSWPrHG8XbJ7FTVy1kAFNWG
	 VkhXR24+Sr72sy1om+B7Ebk7wUvouNE4lo1xfJnOibZtDxXRzsJx5DCnM05QZVHThKpkG
	 53v9H+mWNyUpgxzSIKuTjnvgZuqOeI9MeV+p9Om1lrG2Vo4aEZ1Kj6ykFqRyCrIJiVnKC
	 RGiCrbiGzlvVAkXNPDdCjw4/8F115NeUEZ2BEx7nky7yEs8LNNWcg5FuHlRVZlyxpSQW2
	 MU7nCUuCiYKq5DiwtsuCkoAQ+BYW4Gkhkv/lB2Wb1hIBotkiUJAtncxadpmqpYLD42w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798319600;
	bh=5zjZgusn5MbKjunfqKdnA5dUrIXweEHmv8bneKHSP7E=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ht0qvSpB/0fwn+emrlB0RAHe9bw79rbbR2kHIAzQV4LGD1NpOVWbN/4L1/4pvyVqP
	 vnrqZYcfsJgpTY7sKIhK4DqHqLb2fVKDxnMk6d0Vuh5z5C0BVrvNlWLmcGLdsWJ09x
	 CDXrkVaQ083z9P/d/9BzdWz2torUKYx+XKR8erBuC9m73YAmzoVORg8o3sMJo2CcIu
	 lxOJd0wrMBmZIXhePuTjTqLcLEbj3qleGbXapakgGayBbcHjvqjMLB+3JymKeQF7lA
	 jxJ5PquEID8+YpU7Srez2l5jvWFmu9NuJHUnJrmdwXlNVZIIMTujYdpwHJfXuVknMc
	 I/sF0FEmgP1TQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DCA1580AF1;
	Sat, 26 Dec 2026 21:13:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C1A9266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:13:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 023BD605EB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:13:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id txPq__zkgkcm for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:13:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DFF76605F9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=NYSSvwkA
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DFF76605F9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:13:17 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bdb7bf1054so28094475e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798319596; x=1798924396;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eAkxDMY4864wbAmOcYJv5HGmgBbKEgEtqjaMUvToDAw=;
 b=NYSSvwkA5nDgCP5nZYyuK1BNy/IFPf1r6VHaYLDyzIsAcptTF+18Vdd9WXgRfKnuKn
 /qRoahhufqCLwa2GXs40QLHLnXVkl3uTiSYL+z+ehPd7Azb/BIpaoyEWv/rlFKgHvpaK
 DNBsswKFG7cUNdBjOnziEt6NIx/L7IIojMq5U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798319596; x=1798924396;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eAkxDMY4864wbAmOcYJv5HGmgBbKEgEtqjaMUvToDAw=;
 b=xTlUDrgWD9JE/ahizgYJRCiQ35KvcffVNa4CQkI5yY3j7DcEG2Ww3k+NYXSodjJ1vk
 Y5WPc8qhw76qk5hmTKVcMr/UMRoJrIlfoyTof15GRb0XAUoBKwD89vj1ZRE2Dj88D1iH
 ZU1ckzGhp6bRjq17KxFZyXloCYvf9a9XITh4vX4GJ/pZVAp0Vl6oJ0o4XwY18AL+rib3
 swT8Q8rtep1txlTy/FCGVxp723sqIUbs+Z8KgUJNgpP+aT7SedTWn+/u59HoR6sLpofI
 EQcPjtddtSP+0HwULTMCSY8cMlGgVr1Utx2Eei19bN29mnJVTW2KZTeWGw3Oalw5A3Mo
 2Cyw==
X-Gm-Message-State: AB4q+uHAIPiEiyQrL8tXmeVtbJtUo5IM5DoCeef9I65XUDCbawmhLl5O
 8BlMXvw2qOJioZ3gN+ZPjSTBJkv5KA1eZYgB0ff1c2aumpZ/ZXGRtKvZangfYU27EwmP9L271uT
 UzGoP6zo=
X-Gm-Gg: AZFdTZfsYlu2LeJx8LvHzTz9553rjphvNAbNS75dzXM9QjpOgt9NTROIcJBucerWJe9
 ZiKopdD3SfVQDwmoglT0t1I/K0J/Ge/Y56Id60Z3f8U0mtNuu9t60gFLV9RmeU9WMru6UZiBnl5
 2H9Vw6D0ZtMfasbH3+zJc/ShWNZPLeulLUw+4QsW7LeHU0ahxWjC8uiA49Rr8uphuYTSJtSeepB
 nPAvEbNJI+Q7BBCk7doD+K13uX/d6LFW970n84KbIDhIfKuP1p35QLgCVf1lEQ3rYDDLmEd0hVs
 aM8IJC9FzB/FkWpHGj+vhkNz3IinGenA2sCJxomRfQMBUd4laNIGd0yVzYMp0nQGUtXT+Af22Wv
 zO/bulAxg6Vnqin/sa/PpuseHJD1L8uoRuDinUEOck1H9DG7WXBXNbI/yN3bXgQXcFMF/Jq1HvB
 Xspd7nTxk22iSVadw0aCaNxmfvW/5p/hn4oUBvV+5IFDKfxNrtdE+EOOqkzrWm5Fdg/RWitIEBw
 uCt1jxQFHTUrFhpNAPsMZINuUXVkKDYCiZCiYXTnDnXpljsyxC990ol6U1VqjKDq7tECfv3sSvA
 D7mmrCMQ+YkAP8R1DuvCHDueABGuJEALAnMqdZZgFBOT93QACfuzFDcOVVrUo/aQhgifaWB9So1
 gdebspnrAmqJzgFxEDlmHkFmSNWkNfPyKh/7l97c2jFucS+rgBiejHEM7Bm0kuZPJJhPTKxPIAI
 ki8m7FDbP+Hs5DSOWyktLVREDJCFW4lUFCXUevW43xp5BY6mDZts3Ye3c3ZMnXoZBZneVLNy4=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id
 5b1f17b1804b1-4bdcf8b091emr260870755e9.24.1798319595714; 
 Sat, 26 Dec 2026 13:13:15 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda37132a1sm470719205e9.2.2026.12.26.13.13.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 13:13:14 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 giulio.benetti@benettiengineering.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Sat, 26 Dec 2026 22:13:08 +0100
Message-ID: <20261226211308.1457809-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] package/qt6/qt6base: add support for extra
 configure options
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

Following the same approach already used for qt5base, add a single
config entry to pass arbitrary qt6base options, which are appended
to the ones generated by Buildroot. This allows to reduce the qt6base
binary size without requiring every qt6base option to be mapped to
Buildroot.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
Changes in v3:
- Drop the "Must be last" comment, since QT_QMAKE_DEVICE_OPTIONS is
  appended later

Changes in v2:
- Rebase on current master.
- Move the option out of the BR2_PACKAGE_QT6BASE_GUI block, so that it
  is also available without the GUI module.
- Use the FEATURE_ prefix in the help example, as done in qt6base.mk.

v2: https://lore.kernel.org/buildroot/20261126160839.1277903-1-dario.binacchi@amarulasolutions.com
v1: https://lore.kernel.org/buildroot/20250910134822.2908515-1-dario.binacchi@amarulasolutions.com

 package/qt6/qt6base/Config.in  | 11 +++++++++++
 package/qt6/qt6base/qt6base.mk |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/package/qt6/qt6base/Config.in b/package/qt6/qt6base/Config.in
index e6bb99de28fa..dc8694fc72b0 100644
--- a/package/qt6/qt6base/Config.in
+++ b/package/qt6/qt6base/Config.in
@@ -17,6 +17,17 @@ config BR2_PACKAGE_QT6BASE
 
 if BR2_PACKAGE_QT6BASE
 
+config BR2_PACKAGE_QT6BASE_CUSTOM_CONF_OPTS
+	string "Custom configuration options"
+	help
+	  Define custom qt6 configuration options which can be used to
+	  enable or disable options not managed by buildroot. These
+	  options are appended to the ones generated by buildroot and
+	  passed to qt6base during configuration.
+
+	  E.g. to disable mimetype handling, add the option
+	  -DFEATURE_mimetype=OFF.
+
 config BR2_PACKAGE_QT6BASE_CONCURRENT
 	bool "concurrent module"
 	help
diff --git a/package/qt6/qt6base/qt6base.mk b/package/qt6/qt6base/qt6base.mk
index 032947417259..8cc63f8fa3b7 100644
--- a/package/qt6/qt6base/qt6base.mk
+++ b/package/qt6/qt6base/qt6base.mk
@@ -426,6 +426,8 @@ else
 QT6BASE_CONF_OPTS += -DFEATURE_zstd=OFF
 endif
 
+QT6BASE_CONF_OPTS += $(call qstrip,$(BR2_PACKAGE_QT6BASE_CUSTOM_CONF_OPTS))
+
 define QT6BASE_RM_USR_MKSPECS
 	$(RM) -rf $(TARGET_DIR)/usr/mkspecs
 endef
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

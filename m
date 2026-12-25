Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFE9606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 12:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SAK7FVlR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuduTOgn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7E126064A;
	Fri, 25 Dec 2026 12:37:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mYUoiCnbPnSh; Fri, 25 Dec 2026 12:37:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F192B6063E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798202229;
	b=dtUS5hT5sxJInqrT2+/vfx3pDyHAjCeyQPPJdpwx6gIgsh7LNUzpDPNvYcc5+3sVg+27
	 WfaOz6caYgRcJ6Xq0Vif8nz7gDiUdr8LyGXm6OkrQwRfKR/bPlBzveLvtZ7tgLF5VB6Kl
	 bq6t30vs4dSC80UVuLbi649MAyzH3BFR0ExSKvX22k0j/sL9sgq71nQoaJnF9m+RGw0A6
	 SErl5A4on0CW1a4CQJiIKpIQ1aVkZU8sFgyzXA7+ra7JTn9nJ08PJQcClQRK3rXJDwiVa
	 8c6DwRFE93umKVcButTaqiqeeQlwX67X1AlzG73Juc2bPst71zga5tHztuTaTU68y6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798202229;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=C7NxVfHdgh2u/3rkkEOKBIFbA2LnMJlRPZQC/2NlOIQ=;
	b=Lkc6A92+lB+Qx4TDmb/DGZsAVGLK6z/GbD48wU+2RjwIyQQkArcrk4oGMBmjCpx/p9Lw
	 HEfYR5tf9ZYB1bpi87cx2jobJ9XOq+i3x6OkSzZxkqwMDoy3IobePpYv/0EkZHcsWqMC1
	 Cww3UXNGS5iMFhnIf2Xpb1VkiheLTU/xZoW52QqUQxoI2kIG12ti5JGX8lV/5PznrcI5i
	 lGzSWdhHM7LwpooLMh4ztqPg3kVKWMB7i9CDjr/OglpkkEjHUMGH/56bqp3TxCCemzJkj
	 4XnjCFPrYb/XgyAYw/ZEcbMW/wVxGUbKVruA6m8A3iFCTuUnZx2zGSynUk2pFVLWTyA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798202229;
	bh=C7NxVfHdgh2u/3rkkEOKBIFbA2LnMJlRPZQC/2NlOIQ=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SAK7FVlRwstfCEc+m/SAFswWzMwfB0rnnlISB6tPjFUBGTS5dD8wgfLKWTFxLzx2p
	 KPS9P4YsXoKxlcbLQw3vC/rywmyEnQWBy/xXFSuCA/qVhRuNN4o2f4HWbINBR5cTVn
	 0M8MVD1cwiho2o7lZl5ku53hUSkoDBrDHfst0UQDmzZlWSfI0oFxme7zIGbikORntt
	 dKneRA89LOWlP3xZVn2Fd9qoGtpoh4wTG/ek1GUXpAl6BZGFzQAQwzgFEnTfdJQioi
	 PACOvo+aRqCo83e3tIqm43JLzp/OsiQc45LtTuE3wHcEqMjLpTGp4mCWMpelHnVh5t
	 cOht+P98Dlx0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F192B6063E;
	Fri, 25 Dec 2026 12:37:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 929112FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 12:37:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 774CF400FD
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 12:37:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nB1qhkB0Ydbq for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 12:37:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D4B63400E2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XuduTOgn
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D4B63400E2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 12:37:06 +0000 (UTC)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f7c08fa3bdso4826315ad.0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 04:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798202226; x=1798807026; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=samWCU753FRa73Nc0kd24eHtW7FoFmbrKStIDlrKTW4=;
 b=XuduTOgnQyyI0rZdZuRSi5KQb6ANEErE14hjTrKFge8ILgnuqxAZSMhDdBacwUxnnd
 vhAxVp9C5l00X2Bkwbdaj2msvj7BrP2s3IODHhiYiaS+VWk9VKttpKGdXYbXK/SAtwD/
 /eBq3POaKXW8DxiwmQ9OoiWkDDcaaIptM9bOzlUWrlxFAmL0pZNNwyUNeNwsq5bmw5Tj
 hKG2waLJnJ6tIKy6qFvEZGQ842K+Z+RNg0hFQNLEkdqKFo84eyHYzUjNjQERiZtltZss
 l1QQaWunYByI3Ngpz/AwKIaLrudqQFU3v1OtvODMbXH7tkqZ/HnJjAnnx1hwfo0HMuOc
 eJHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798202226; x=1798807026;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=samWCU753FRa73Nc0kd24eHtW7FoFmbrKStIDlrKTW4=;
 b=zE6GwDFewHIUubzX3HfCG6W+2Sr8TT1b5cQ1WPSwtdHV7Ep+a3zOwvAfzWs0UgIGVc
 httIjjOU4IcTSgsLP3juPY+zazwltVbH0gc+GesVYaxnRMhDi8JHyYxYAkBmoHq8C+d+
 XXfgEU02BG+JUWv88DHVQnbwyte7CWLInNeUaEr99S7YatAS5ipr7jCDvs3FFbEgIXey
 owdSH82zb8m4YdMBBTmohI3SnE2AU8FAg0ZFhICN6KKuBkCjywU2a7y3hPfb4uwsdc5l
 YTckUpe5arWo6lbwzfUjJmPJhQaHQ0Axzo9v9MqNW8wu9euZwVp/UYVNaxU1ZtdGPI6p
 8IKQ==
X-Gm-Message-State: AB4q+uE1unnQrMYe/K4kID3bZKXd8VlMlRvUoIC/gzT9HHEwkw6/a1H5
 T4wVQW550cGRV6EdeVFESB8yxLEacWBJq6Eykl0hDA2gB/ySKXc8LxlLpRNqWMc7D9A=
X-Gm-Gg: AZFdTZfLNYeJknLyCYr7Toc7XQmyRZbI7jkhjFeQvKK8VajFolLcplnJXnRAEQXIuGP
 OvzcB7O2m3GOMCoRTSic5t5UIhR+R2k6ouGgV7i7DbuAfKAdp2tHSZDD4x1yCoLXjH1XDTOxEZl
 v8zYh1KNLe66il7EXIqWcsuSHGYBml3YTWxGDaLBieXnViNsHV/TNd8THmsM4v2OrqKV8acVbM/
 WugDOswnLhxskFDPHqYsPwsFuByt8wa8+qYf428C68/pefdWUr7hCfMNVJUcg09U17/NUy5qFsX
 O3XZ71OHMlj/rzHheiaHQHNMraRxfpwlXrE8nGgfd7zoZDkOdjZKETQY6j0VkQ3ZHI/9mlfs2Pe
 MXHMf+BAmqslhITLM6jrH+SOotsClDM5rp2uZ65hnk9aWP5Mp+E/BNKmyfWKgyMvdT/1i7tUlr7
 4Gz2T388NsWC9SFApEqYmxsSXCwzLYI1gHegFkKOhudYASP9xQMCcr+3cF+DKaueJIjSTubSKPR
 u1lonoNq9lxrVCV5oHxl70tNsrhGsSjfpA3oIntqmHDUN6aWRSMEwOFoQxJCFO8h/eRMKVUIFYf
 OrCn3Pt7iDLol6xXm/5YD/xBE/IGPpzG1V4QvHAZQVfUsyPWb9aAvecAaFlOwa0Db3X5At92
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id
 d9443c01a7336-2f7722ff46cmr100338825ad.34.1798202225436; 
 Fri, 25 Dec 2026 04:37:05 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f75afe41d3sm95582115ad.41.2026.12.25.04.37.04
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 04:37:05 -0800 (PST)
Date: Fri, 25 Dec 2026 20:37:01 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Message-ID: <ay5jbRv2cZc4CZ01@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH] package/xterm: Fix tgetent cross-compile probe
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xterm's configure probes for the tgetent() library by compiling and
running test programs, which cannot work when cross-compiling and can
leave xterm linked without the required termcap/terminfo library:

  resize.c: undefined reference to 'tgetent'

Preset cf_cv_lib_tgetent via ncurses' pkg-config metadata so xterm links
against the configured ncurses and any split terminfo libraries.

Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>
---
 package/xterm/xterm.mk | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/package/xterm/xterm.mk b/package/xterm/xterm.mk
index ee82551b4b..112412dcc3 100644
--- a/package/xterm/xterm.mk
+++ b/package/xterm/xterm.mk
@@ -18,6 +18,14 @@ XTERM_CONF_OPTS = --enable-256-color \
 # Avoid freetype2 path poisoning by imake
 XTERM_CONF_ENV = ac_cv_path_IMAKE=""
 
+# xterm's configure detects the tgetent() library by running test programs,
+# which cannot work when cross-compiling and can leave xterm linked without
+# the required termcap/terminfo library. Preset the cache variable from
+# ncurses' pkg-config metadata so it picks up ncurses/ncursesw and any
+# separate terminfo library (e.g. -ltinfo / -ltinfow).
+XTERM_CONF_ENV += \
+	cf_cv_lib_tgetent="$$($(PKG_CONFIG_HOST_BINARY) --libs ncurses)"
+
 ifeq ($(BR2_PACKAGE_XLIB_LIBXFT),y)
 XTERM_DEPENDENCIES += xlib_libXft
 XTERM_CONF_OPTS += --enable-freetype \
-- 
2.39.5

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

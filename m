Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06BE606A320
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 13:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ckfpOVuE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl7wrobq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B83A682236;
	Wed, 16 Dec 2026 13:28:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IGp7JlY3PH62; Wed, 16 Dec 2026 13:28:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D3C5982243
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427719;
	b=pIZnxjgakn7ETSjt0ykISYqhVcq/qCdpWfKSAgjc8JL//VduGWcfPvjpqBfUfjkIz3C/
	 IoY0oSLLwXzA1z4vM8f5A36wKo4rIAA57/xUc5xJ1gp3/6ozMaFYuHUwwos/XlBnrjh48
	 XwD5bLial7XpC2F+jvEyp4mIDkW8CnPmemo2SCUeCr29LLvwEMlb+TbFftM7ux3RMDlDD
	 +1jAKuqw8waa+8yPYzYAa9hfq0vAzN2O1reDG3rSXVEvUOM7CzmAwetXt56f7zJZCsIOu
	 8aNu2ZOkwUvdsSdfwQ7wS4Cir8+m+pHFDVan830J76DpGSB1cF9TxG0dVHkr0VDjCSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427719;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/xKo3kPFxhYvJRzog7hCWnzAdEw5/LCgirrmvGXM6wA=;
	b=JF0dD+cdAuQDgCyPicufO1ufJPtt5rd75DjRD4WEcK0xbpi7saEUs/NRFUQFVJPW9MiX
	 8Czj2QBwsGug6vEujW55P072N70UtsprfEkrIr63o+cuDxHJXki9VEGC8mXrnjUemAn2k
	 ZlWyzHHHRiP1KJurcEfIpJH3O5yxn7Lrnf6seliPUA6r+sNW77qzyizDO6to8q3qGJ2WK
	 CB+8ZrCxpMKHEsy5uRhUQHZtT0xxhG9mswGRlqJnVmE44n9Zpflp+tX/53nysTc3SsPHf
	 rTFRcRwtIs0xT+eNh2bf1e5Xa9e+lSxs0TN2k40hF+iyA5/4Zs1JFf7f4U0twV22v1A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl7wrobq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797427718;
	bh=/xKo3kPFxhYvJRzog7hCWnzAdEw5/LCgirrmvGXM6wA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ckfpOVuEw4/vCzXCTX003LTxHomClIeGdRwc3FNPkLe9dxGOMGgaK+ON/k+AYxqOn
	 McczZMAy+17xvttXP4l79t8Q4dmn6PqwOpBdOYfCYE+GiL5so2gBuzgq5Mi3T/9Pvn
	 Tbxiwig46jrK9u2fYuNOsDMS0WMu5POQ+QyRsdzX8Ko2k0o1csrGoPf+SJyl5XKOeq
	 a/ob1zzpF+E8Xb3bS4FTcHHYNyQOy6o2mx3oNmJYzGSS/P4y+BMwNjN+T9DGf6Sgms
	 xrc40M6CyztZQxIkZIk6uZ0XU6eId0uIVEFtIQ4yYgcyUisq/tsXt9qNYa5wmzRvjs
	 b9qhO0fbn8QOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3C5982243;
	Wed, 16 Dec 2026 13:28:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D342F1BF
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C38FC821E2
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6zHcSJccWYiI for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 13:28:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CEE25821A5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Yl7wrobq
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CEE25821A5
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:33 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1230737f8f.1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 05:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797427711; x=1798032511; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=66/sEi6KfF7lJwmrWZ0moBsKRSjeqPFR/TF2kTqbyiM=;
 b=Yl7wrobq9SXduAxj7yy9cIoe3La4Lnp971hPelCfdpfKZ/x+nacxbxci45pxFk87uK
 9Qsp/Z7eP1J12iFrdisgFi33fsnGjvi3GA+Z9i70hHF1LHjnbfVqC5AIGwtzNBl7C6Yv
 9kfROwa3R0s+i/NvfVW4HtX0EIGZAfP3vhnj98nHkyfUdGpSlPrD/Y3YUBQmkGn3dY0C
 Pel3+7D12ZIDkCHoLIiQKcbQEvEMjy0LuEdc4IMn0fbQVY80j70v+F3D2Ev4DG3UOLbG
 tcGzsIVXKl4qd8JpJXhQguDhH0f8QXXfr7f6o38ejr4Xuu/j9uGtaiDsNUT9G4xBi4gz
 Kkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427711; x=1798032511;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=66/sEi6KfF7lJwmrWZ0moBsKRSjeqPFR/TF2kTqbyiM=;
 b=iXyryM/H609/3GQHM7b5hmeWiUrmRnJno91FGzruRiKFj8fBhgadg2BBdg2xht7KXg
 TY93XVMQhtGk+ZwRWHGn7o3l2QVK7xDMMvXnxKBIGzhViX6LW4egsW1sZ6tqD2tMTg8v
 PAKDyCbdtev5Bscg61/iErSgz5FFcQS/y0IxNtpgXEXN6bBBwQ7tggxBaWQUugOu2WxZ
 fNZWlj9yw1q+FIo1mUjRYAQdE2NAVBDu3BqiIUlFB9IhwTClAFt8pOGSp4waKo5i9U3i
 GLoS/fwOgZPE9oavnurhhdJm9yyl/iepKLR1UPr4KcYAQsjPnf8TPB0owI9w0AZY1055
 FBeQ==
X-Gm-Message-State: AB4q+uHMQxwS0fp5m/5MEwP55Cm/nB071gEqQzao1XXAFn0aQ2+n0LIX
 Gb97hG1gqbzr+IIzDw01vrZCsGXalE1SyUHo55bxe8nwzqDerdsRT15Rn3JVKvhI
X-Gm-Gg: AZFdTZe0x5F2EPyHl0/17msMXDNYLW+SDW1pOfqZOYpma/6O4wwbmomoHhwjwcgs94A
 pYyVlpDvEGhFgqGgX+55MgcXJdg8T/SgQN2FVkkE8VRc4uVlzEYDZZa88uHL3Krkeu55XR6J1jU
 JACOLFnOU9EzmKONZrHiMAzi8+oricbeJiqHcHn0YIjTzKXyX2AnH1CioSQNWNDBbbWOblaKe3H
 ZLRJddDBtBl3D5rU9vgjr1vHEThN5lklKeEChVx9SUrznG6Lv+/5SiLLBENEkkmWLUmuMIR61Vq
 +LEnTo7y19//kAaxv7jqIfQIT1K6y2wPz6MCsLv9ppI+R9HQ/+1NCanB50KCN8Nbi2Y3RABsFvC
 7R5hjlT612XXkFAjzu91+kynFnd9jMMqCHoR6m+Rj86KC9LzxRtpfhKVZbqffopFE+seWT9BPPr
 aZfDk6JKY6iiXvsNR1whZ02i4Ra9rV8KVYjXRD2qSdo2L6CaBE0tdELZGQUUyYQU+1YrCNl1VSA
 q+lna0GRSmZKDnlDDRkcPxTujYhjet6oAXW1WT41/RKpTu/CCDTFyWP8VsKSej0xjR+NDB8QaVY
 80n/dwlnQEZzDYJvBNGE6ax9gOQTHkcxFhgKfA5iLwpWJN1fRYsocmG8SDIsD6aNfZOdbhsO
X-Received: by 2002:a05:600c:674d:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd92d3d312mr52855695e9.25.1797427711535; 
 Wed, 16 Dec 2026 05:28:31 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm161711425e9.7.2026.12.16.05.28.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:28:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 14:28:23 +0100
Message-ID: <20261216132823.2581281-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
References: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 6/6] package/cryptsetup: enable dm-crypt in
 the kernel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Etienne Carriere <etienne.carriere@foss.st.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cryptsetup sets up dm-crypt devices, so it needs dm-crypt in the
kernel. Enable it, like lvm2 does for device-mapper.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- new patch, split from "package/cryptsetup: enable the kernel options
  it needs": enable dm-crypt only, not AF_ALG [Baruch Siach]

 package/cryptsetup/cryptsetup.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/cryptsetup/cryptsetup.mk b/package/cryptsetup/cryptsetup.mk
index 23395aac40..8ecf9c862a 100644
--- a/package/cryptsetup/cryptsetup.mk
+++ b/package/cryptsetup/cryptsetup.mk
@@ -62,6 +62,12 @@ ifeq ($(BR2_STATIC_LIBS),y)
 CRYPTSETUP_CONF_OPTS += --disable-external-tokens
 endif
 
+define CRYPTSETUP_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_MD)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_BLK_DEV_DM)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DM_CRYPT)
+endef
+
 HOST_CRYPTSETUP_DEPENDENCIES = \
 	host-pkgconf \
 	host-lvm2 \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

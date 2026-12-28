Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3000606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 00:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZfqgVZMA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=nbxfB1co
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 974066060B;
	Mon, 28 Dec 2026 00:09:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ILFu_yRZhBRL; Mon, 28 Dec 2026 00:09:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 975686060E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798416587;
	b=a1Qz0crl7HoGhhHS1qZ0perRsqy8KbpPNt6Y13Bzdv8YzGU+PzpoeIvWsxF9zsMDXUuR
	 vFACa0fNi/pQ/ZAtPOpEQRrYcPh3OxTCLR/KvPDxYA2zzWjQhGhmAimpEKSb/oBtcptii
	 5pgqnrEX/cW8PcWgVK18y7kPpElTrWTdIByDZ10AO5Nal7j/MKLyvueMpbyfpPXVLA4ua
	 7EpHezLdsgIOEBRA5FBD3P7No7st6Dh8q2KZcWPUSjIRw67qz4SIC3PTDaunm2gBbx1SM
	 G2eBHu5pmxjI0nwzjOb84x/VU23eTP3R1cnIjZmhv/9rNYyUfDfCfnC2uvvUTfr5sRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798416587;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=FTefWQEMY2gVKOZOihfTR2ZSELx0FumjVJze4WK9XtI=;
	b=s6UK1pi7cUnJ2PN2rlPw8Ow7f0wj7ymHI79XgEZxMGj1MQjEqjaCTCM6JbdSwEW+yAyi
	 M/KjYl2AudHknUndzJDI6/fjLLJGeKtl0qfoa7mgIx8fHS6k8/nG/2doqkFPGRaM+3mFT
	 PaUSIxxLtl26164jLvxTH/0c1xd4eP7XZyiIpQgEOeBOT7OkkUplVReWRsZPksH5s8SZQ
	 H9WuL7Mpj7jQMs7B4uSWs9YuwaoVa8fNs0UbWZ8r7x0gGUlUnjuAWEPpg7RAodjqYP8Nt
	 rCzsB3pHTYXmC46QHrUCNrOQY7h+pVnHnJo6CWVn+sbTmzuW3hUu99xQHJKPmhglPaw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798416587;
	bh=FTefWQEMY2gVKOZOihfTR2ZSELx0FumjVJze4WK9XtI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ZfqgVZMAN0K7YMM/iuv1P9runjCU1JidTQ4Kf7FtRLE40aRk/hCH/PlhEiAwc0HRq
	 eMWDRZ5HOigB+rCVME0x8FkAPIfW9vQqVjWF3rXsQL4EvRI/MCDgSYgOUh1vFBJGX5
	 +b69ORyAtaiEVewIjRIsZfqBftndsA+TfLCIHetTg6tFlVTYyzjutO1k8xZs9Rq/ix
	 sU7U1QF7ZwpRRD1HRTXu5B3H27T0fPepDYTUIaLLMDjQV82K/+NmVJowK/Qg4Eb6Ey
	 qRq37DDjGISysXEkAOKQtR4LT+gyGCOEfjN8RTWkrv6Yx4BlSOKAkQ+fa7MZngEHRS
	 9TpdJk0Rd8BhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 975686060E;
	Mon, 28 Dec 2026 00:09:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 379EE296
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 00:09:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2942F8085A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 00:09:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N5v2vsCjn6t7 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 00:09:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0BE4D80848
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nbxfB1co
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com
 [IPv6:2a00:1450:4864:20::52a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0BE4D80848
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 00:09:44 +0000 (UTC)
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6ceed510723so4989349a12.0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798416583; x=1799021383; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PaJBOF6BaBvSmFyyV5nLW4tGrp7qy7CCKwH1NaKwkUM=;
 b=nbxfB1cop8J9Nen6lXeMOt6/fcLaHhXLdZrNPfWLN9YhcMwiZq5OxilZvXvp/Q28/F
 0sggOZAIMYW4aSCxC1v+WqMCCMx1Qb4+0g6fmNjZzLAFIG5OCtEPc5wH7BIiA2KyacT2
 NShTdC5HKasmGV2ow2ScDGUbQ9g0UsDeEp/pbqOqV6mjVQbeRZnAKn9iKQ3/NpLE3MXH
 F/u6TEeepCDkCUG6X0ihn10q0cwZWkX/DCnfBKDy4F0mUz9g98tsC8+JHdWWWKsKh5EZ
 Z1Irj/hhE/A8RAeud4KDvKLfunBrkuZfAt/HY+psOKsxNXP5UtIz4kpXDtcMF3cyIPn2
 zOlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798416583; x=1799021383;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PaJBOF6BaBvSmFyyV5nLW4tGrp7qy7CCKwH1NaKwkUM=;
 b=LXtq0Rb6DqXi6OGb2Pq5nwEEPOFfJ0vDsunwh0qgwIVgVUxX6V+YdxuVIJMmWj14u5
 Es1d15VNbYErwxotzvSEYM5dNDQmxjzpxd2WqYngmsCWUQhgHRwzDkbOKWSrp/oE4n2O
 rG7Ei/gk6iOOUtACSnw6lAQmC3sKZQ3O5t3k7B8Fy3JFqZK+sMBQ6eiT98pMaVBi56Xr
 EzTgKGe1ftjYuRxp7Tw96ll0SLq0UTkTRxMHOyqmzmYDwze4heODbhLvV3L8+P66vmQs
 19H2e0Ot8cUCTLpMzBy6nlUmzXtFbifrpFFuTUyJC9zbO7F3qysAAQFvykD7TnuOtepC
 W0CA==
X-Gm-Message-State: AB4q+uFwFhvPY5sSYZ1i5JKcO8nUn0UG4Q9JixEuH4841nooCntHjd71
 t9zh/oMxmwifq4f0gCKBiP7DwppBob4Acw1DVnIo+nxCoL1kFX2w5GY7/ZwJyg==
X-Gm-Gg: AZFdTZdUH86XYlGuoTANyNQh5OaUyxI+Z/4zbGkPpsI/5YzSyK4qU1Ym/2k0fvBHH9N
 LTffKHAlH1Tm7ye8fkjV4DW99FQJkDWGu8ch9FH+Askm1HWzOKhGfvk2v3eohcZfZx97GYySPlD
 DpV8pnfqLhT+GeG5sARxjcTvAQNIyZopPXqtUTRKAywgah0fRVbQznLSxEzXQ1Pj0GEV0txsLmi
 23nnW+76yPH/aX2ZSxZUapk6MV4GrshrEzyUGuK1HAA1x7atnpKejmhg6lrOp5ve9mK085eOGJM
 4qD+BSrL+aiDIVwF8c3KpGQRtxryJkR1HVewvfvDu9fErhJFs2oTzyZy/VSzW5tePFvjmaEirnf
 w7FJiWCxsDhicLj/XVgQnMXv7KUVs6ySB8A15c5zae69NxxCBCz0Yu796YspMBUrYYSQ25RJJmG
 wb2iNwzbhtycc9ofZGH0hzSVXMjgF9L2iJ4rJ/kL1sYRydyYNitoZ5Wmq6mt0r3dppzyr7oAr2i
 n7KcQBL6LqVPVWqecF2zLDLurdLIqUn50kBnmaz3As28+aHquE8qfRcm+ROocaup+bwCdCpvfS1
 HHgdCd6fFfpFuWP8JT7oI2hjSp20T4lHnUdT/ecojralFymicpmXHsXlDXP5ErVZ/D1LIB/3L7O
 bYB0HBV10NjN0ksfOPRP1GQjUSrzuKjc/p8f/rJhgUZvyPi3Sp4M=
X-Received: by 2002:a05:6402:5110:b0:6d2:980:e661 with SMTP id
 4fb4d7f45d1cf-6d2fcc614fdmr9592705a12.6.1798416582836; 
 Sun, 27 Dec 2026 16:09:42 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d2c935e686sm5369725a12.9.2026.12.27.16.09.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 16:09:42 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 01:09:40 +0100
Message-Id: <20261228000941.2726506-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/fwupd: fix the modem-manager
 plugin condition
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The condition compares three options to "yyyy", so the plugin was never
enabled. Fix it, and backport the upstream fix for the plugin build
failure that this uncovers.

Affects 2024.08 and later, including all maintenance branches.

Fixes: 3ec6223b14f70beca551c5551d22f118db54c2aa ("package/fwupd: new package")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - new patch, found thanks to Thomas' review of the plugin options

 ...x-api-change-for-function-fu_chunk_a.patch | 35 +++++++++++++++++++
 package/fwupd/fwupd.mk                        |  2 +-
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 package/fwupd/0002-modem-manager-fix-api-change-for-function-fu_chunk_a.patch

diff --git a/package/fwupd/0002-modem-manager-fix-api-change-for-function-fu_chunk_a.patch b/package/fwupd/0002-modem-manager-fix-api-change-for-function-fu_chunk_a.patch
new file mode 100644
index 0000000000..3ff191c1e9
--- /dev/null
+++ b/package/fwupd/0002-modem-manager-fix-api-change-for-function-fu_chunk_a.patch
@@ -0,0 +1,35 @@
+From 4922fc17ba3a02d9ec3296c86d084373b0dd21cf Mon Sep 17 00:00:00 2001
+From: Florian Eckert <fe@dev.tdt.de>
+Date: Fri, 21 Feb 2025 13:18:25 +0100
+Subject: [PATCH] modem-manager: fix api change for function
+ fu_chunk_array_new_from_bytes
+
+Update API to fix compilation error that was added with commit:
+88050eef680945af4cbed1379a035c7574ee2ce4
+
+Signed-off-by: Florian Eckert <fe@dev.tdt.de>
+Upstream: https://github.com/fwupd/fwupd/commit/9c20ba535f27bfbb6a7a29aebec67dd7a945fdc6
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ plugins/modem-manager/fu-dfota-updater.c | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/plugins/modem-manager/fu-dfota-updater.c b/plugins/modem-manager/fu-dfota-updater.c
+index 04125d540..166958daf 100644
+--- a/plugins/modem-manager/fu-dfota-updater.c
++++ b/plugins/modem-manager/fu-dfota-updater.c
+@@ -173,7 +173,10 @@ fu_dfota_updater_parse_upload_result(FuDfotaUpdater *self,
+ gboolean
+ fu_dfota_updater_upload_firmware(FuDfotaUpdater *self, GBytes *fw, GError **error)
+ {
+-	g_autoptr(FuChunkArray) chunks = fu_chunk_array_new_from_bytes(fw, 0x0, 0x800);
++	g_autoptr(FuChunkArray) chunks = fu_chunk_array_new_from_bytes(fw,
++								       FU_CHUNK_ADDR_OFFSET_NONE,
++								       FU_CHUNK_PAGESZ_NONE,
++								       0x800);
+ 	guint chunk_count = fu_chunk_array_length(chunks);
+ 	g_autofree gchar *checksum = fu_dfota_updater_compute_checksum(fw);
+ 	g_autofree gchar *checksum_parsed = NULL;
+-- 
+2.34.1
+
diff --git a/package/fwupd/fwupd.mk b/package/fwupd/fwupd.mk
index 1fc1a4340b..9357298761 100644
--- a/package/fwupd/fwupd.mk
+++ b/package/fwupd/fwupd.mk
@@ -159,7 +159,7 @@ else
 FWUPD_CONF_OPTS += -Dplugin_redfish=disabled -Dcurl=disabled
 endif
 
-ifeq ($(BR2_PACKAGE_LIBMBIM)$(BR2_PACKAGE_LIBQMI)$(BR2_PACKAGE_MODEM_MANAGER),yyyy)
+ifeq ($(BR2_PACKAGE_LIBMBIM)$(BR2_PACKAGE_LIBQMI)$(BR2_PACKAGE_MODEM_MANAGER),yyy)
 FWUPD_DEPENDENCIES += libmbim libqmi modem-manager
 FWUPD_CONF_OPTS += -Dplugin_modem_manager=enabled
 else
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

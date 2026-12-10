Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10A4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 19:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CgWYxrHl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DED1820B7;
	Thu, 10 Dec 2026 19:55:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6ScQzEZHHGDQ; Thu, 10 Dec 2026 19:54:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B0C782015
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796932499;
	b=BfOzHQk1w/+/zmMesOUE1ELD3CvUTwzbjnlZmNNdrdwJtpHgf2z4bTZIj4qLsrKh0J6M
	 JGAj0l/z5bgjqMqKP22HVj5rceVVOYGAFEw+lwP+/a61Bj0OGjkqfsCW0LfJMoi/sUtG5
	 Pz0rnLFUN8g4I9YtBN2hIKeD9IZU7VG7YMFYcrCEGyTt3ddAm0C4h5gRZBF6uzPbSZrST
	 qfYHZSjClyzLYJCTfMcVY2KQi/n7bDeteBVFMRigzDJQGGIpKlk0cvzDYtFe5Cy6h4FuC
	 0a1uneLAQnzdaGEz8pbeCcPRRz4kreimj9TANni1X0XwdmL1WUJthGQI++DplbyR/5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932499;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+GEffQlM03c1MxN+u/SL6R4x4xGxq1dOGtdLn3ndyG0=;
	b=dL+bUo+usa3Vre8PSMUNDLgk35hmqM5e6gr1gfw4N5NQ/JVTlhRBOQZ/Qg3CIYD/L+Dc
	 rDr2jnMR2JqvOXV2HFnYC+LZpKrfIaxorICDUnh6qFkqEZH/x6OpAdi/jc5jRo+2W+qQL
	 ZaV4B0lHQOsVCfw+TLWHkW5T+Gv/YSmCB/qkHX/KXNODk6Ccxt5Ik6u8q52VAqdqru/gV
	 FGolTAI3Fg9/vpxHBPDoZhAy1i4pYHGofn0rT+Xc9xxlZinH+8tS3zARxFW6Fzt2shOHv
	 efN1ws97rDQesctXfTIA9Fgs3KqgI9diQ95xRCtpj4jGEUPnaYUNwRVAuKOwE49RIRg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796932499;
	bh=+GEffQlM03c1MxN+u/SL6R4x4xGxq1dOGtdLn3ndyG0=;
	h=Date:References:In-Reply-To:To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=CgWYxrHlrlYXUhEulpAwFPBnfRawR6m+4AUdP1mBi6x/tUmePo+vOhw0viJFxIyBO
	 nrRKnN1g3Vfj1ANftNxOpihCaM8XhkWzjWUmlaMG/gz2Eow0KMbA1QHpyV0IWzp1rm
	 GpJebM0TgGwXgFdlSEsWo6o7HEbUiwrVrQIhXHYy/h86fN0x4pIaIy0qkIcgO0OQb7
	 o438x3IdDGrg+qDx8u1fKQpAGko30KzYItQp/KqywRU/xD/Ra8pWJlZ6xGt/2KRmJw
	 t0Fi4lBVwHafEeNo1HSjbNTvewjn/k8VU43Oiui6dtJ0yEAsrPacrU3uyBqt664Nk9
	 ok3H5QFKE1ueA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B0C782015;
	Thu, 10 Dec 2026 19:54:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 168C3426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 07BC981FB8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id goZ24yZ9PUb9 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 19:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 71D5F820AF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=luca.ceresoli@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 71D5F820AF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id E8478C026F0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:55:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4886260861;
 Thu, 10 Dec 2026 19:54:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 83FAC11ED06AC; Thu, 10 Dec 2026 20:54:51 +0100 (CET)
Date: Thu, 10 Dec 2026 20:54:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-ti-sgx-updates-bbb-v1-5-9fa12ce11d8d@bootlin.com>
References: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
In-Reply-To: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
To: buildroot@buildroot.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 5/5] configs/beaglebone: add workaround patch to
 let glmark2-es2-drm run on the TI SGX driver
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Luca Ceresoli via buildroot <buildroot@buildroot.org>
Reply-To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?utf-8?q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Lothar Felten <lothar.felten@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

glmark2-es2-drm fails on the BBB:

  # glmark2-es2-drm
  MESA: info: Loaded libpvr_dri_support.so
  Warning: DRM_CAP_ASYNC_PAGE_FLIP not supported, falling back to 'mailbox' mode for SwapInterval(0).
  Error: Failed to find suitable EGL config
  Error: Error: Couldn't get GL visual config!
  Error: main: Could not initialize canvas
  MESA: info: Unloaded libpvr_dri_support.so
  #

Add a simple workaround to let it run.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 ...rst-config-when-no-config-scores-positive.patch | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/board/beagleboard/beaglebone/patches/glmark2/0001-egl-fall-back-to-first-config-when-no-config-scores-positive.patch b/board/beagleboard/beaglebone/patches/glmark2/0001-egl-fall-back-to-first-config-when-no-config-scores-positive.patch
new file mode 100644
index 000000000000..f3f31d24f0ab
--- /dev/null
+++ b/board/beagleboard/beaglebone/patches/glmark2/0001-egl-fall-back-to-first-config-when-no-config-scores-positive.patch
@@ -0,0 +1,48 @@
+egl: fall back to the first returned config when no config scores positive
+
+The PowerVR SGX gallium driver as used on TI AM335x only exposes EGLConfigs
+with EGL_DEPTH_SIZE == 0. Those configs can never score positively against
+the default visual profile, because GLVisualConfig::score_component()
+penalises any config that lacks a depth buffer while the default requested
+visual config has depth = 1 with an "unacceptable" penalty of -1000.
+
+As a result, on such drivers glmark2 aborts with "Failed to find suitable
+EGL config" even though perfectly usable configs were returned by
+eglChooseConfig().
+
+Instead of aborting, fall back to the first returned config when no
+config scored > 0, and log a message. This lets the benchmark run.
+
+Upstream: N/A (workaround specific to TI SGX)
+Assisted-by: opencode:GLM-5.3-Flash
+Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
+---
+ src/gl-state-egl.cpp | 12 ++++++++++--
+ 1 file changed, 10 insertions(+), 2 deletions(-)
+
+diff --git a/src/gl-state-egl.cpp b/src/gl-state-egl.cpp
+index 6ab19755..2e8a7dd6 100644
+--- a/src/gl-state-egl.cpp
++++ b/src/gl-state-egl.cpp
+@@ -682,8 +682,16 @@ GLStateEGL::gotValidConfig()
+     // Select the best matching config
+     egl_config_ = select_best_config(configs);
+     if (!egl_config_) {
+-        Log::error("Failed to find suitable EGL config\n");
+-        return false;
++        //
++        // Some drivers (e.g. the PowerVR SGX gallium driver) only expose
++        // configs with EGL_DEPTH_SIZE == 0, which can never score
++        // positively against the default visual profile (it requires
++        // depth >= 1). Fall back to the first returned config so that
++        // the benchmark still runs.
++        //
++        Log::info("Failed to find suitable EGL config, falling back to "
++                  "the first returned config\n");
++        egl_config_ = configs[0];
+     }
+
+     vector<EglConfig> configVec;
+--
+2.43.0
+

-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

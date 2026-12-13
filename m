Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E7D606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 18:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NWD5EYQP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Q1dqY1fS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EEE94068D;
	Sun, 13 Dec 2026 18:41:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zc1130XB-cyp; Sun, 13 Dec 2026 18:41:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 229434068F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797187291;
	b=imt7ek+KjHXDCc24APp05Y/tnwrrGueYwVMQMreRePpM1A1xF5OlZpsh9QCMeYb19D6B
	 nAmOwsWXUWa/0UvMCSMwN+uQF4Sb5JFv1Z2Z9sSAczgElwGJEoOU2xjGvNx8vNU3ujOb+
	 kSWWxF+4iZqMBVhGkH1+BJjIpVOGBu4atz882tuDk7ruK+zHZ+DD4TEMVLhrhxMD2dQdW
	 LOUA4NgLsMmJ84CxIzF1dpjkM7Pq3SO6st/tKiooIsqS70L7989jYMgN0SDFgKF2MU5or
	 58MElJV4eEz3mMkMxjtgW4lOgsd8UO/JoG20Lnrxhmuguo+a3bfgVKG8w+agQbFM9IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797187291;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mr3WlUCcKKqW62MDaWxg7wR1vJg7EyCzoq/ZCHkD9Dg=;
	b=kSwlZnAUazUNvyZGEHqC+4j3WLUpdccJgcpGdvu78cVRps7V33AG1PTEjQr1J/tXrL9F
	 +F0CP0HVzCH3Li+EjRDVO24jqEwmbYzwrOvDAEJM+t00jmaA5kF5hvm+tCTdf5M/gTmxl
	 V81KzA+l3tmR8ZageDLJhcurX5PiF8XijkkSZ/HYBVpzr8bA5jiJbI9D1y+pr0T9FYJ8H
	 0y/igcrHEh/OlbYryvZKPIOIffjRz/5xJEWxfXNwLjpa4f1sWWTphWvKkC47jB4zXNOAF
	 68oV9FGqivPosBqbm6d7cHpZW5M6uzUpFfPDd0LcKjj3uoTg/kjs8UJHyDZSNW5f8BQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797187291;
	bh=mr3WlUCcKKqW62MDaWxg7wR1vJg7EyCzoq/ZCHkD9Dg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NWD5EYQPH3xNSdxfNe81/gS8Lboj5QdO1Dd1pPsCWM1Igc6HcsW8tt2BvJ9q9SyR/
	 uPXtL7jhvNJQUiZa/TltuSFPfSO89qMqVHI5tCLBD+iczjtd+T86ZwNPwfGdjrHwqA
	 tZeZg/cHDFPCuTo2/wCCeG3Bc8BRmGZiox3AnbOxABGOc/2BjpLTRoyCFVScHzt24t
	 RrKnnKCNma2tGB1OPRT2a67XcMqLv0Tn0bYzvoqyK7Oed1J+ioC8KfCzZhuDG4HeiX
	 XRK/oBkOL9li619dyXqR01ab6Wz5xc94oZRI4AAWdKQnclkw57g+TQwD3fBWFB5C0e
	 6AcIyXFI/ng8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 229434068F;
	Sun, 13 Dec 2026 18:41:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0274125E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:41:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F3B7E400C7
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:41:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u4XNN61ZRBfu for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 18:41:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BCAF040087
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=Q1dqY1fS
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BCAF040087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797187286;
 bh=9nRr+3/+3DRzK7l7jJ6CJACpljNFPySW846muFYk/dc=;
 h=From:To:Subject:Date:From;
 b=Q1dqY1fSKjX4G8j7IdbR9RBJ/Vi8sulMcRh1GWsF8tDJwJfsYf0903qgvkpFWdx6B
 vhKykN51IOvjf9v8Rx671S4CDBmb7AbF4Q/YwbBiSgTgdxhVNx/xvOOKNH5fJwX0JO
 vlsX47K4c25yrHbgay/VJOLSLbO6C/fcyuD2hQPQyhlp3bYxffjM85Z1Qnc4/118Gr
 wJuSkUse29Ipam1icwjK2E7CV7DcrAWI4WAwv3ifgghZCvIFHRz/6Bn/6PnoWZ5Dc3
 oQDGjOjLpWFEPcDFJ2fSTi+XJ9oM2c6j9xyI+jGGjmzRqhRe75mbmV0ruRnQHZxMDM
 oj8fgw0SYx+Nw==
X-KAS-Sym: v3:f51bdf72230551df:BIjV1PK02UsJ16/EaWVcsVgB6ae+yKGRrCcoVAlRZMxUJ
 GbpPfupoxEOidKcOAphjoj/vuaK9QMiRaRSWEkli7c2QyvFzBaMIcDE/N0zQQUhAfdrr8v0XAGY
 Z7y4y/if95zBmfkpgnQ95TQpxVl6qYU+bdQXi87Hh6BVMFnepdb/RcCy79ySQMlfkoS2GipGD8J
 ZVph4dX/zKzDut+FmsmMfIaKRB9CvBwG6Yepe82kMJWar58mH/ILizF69WGyqlSSmzLSFnwcCu2
 WmUSfrbZZ3cUsp6sToQw9+LeaQGoEiU4hSHZYJM8ZOAOuitb7CYqUd4zB5EP+5rvrMZ2tf2g==:
 htlKddxAzjCQphkUIxe+XOdujhFjvtSJDZ07V9KnxaTaZ1D7HfYIwtRrFx5R2v86HprmhfJgjSs
 ckPzzDLbYutbx3wBU7uYGMcjFa9n/Jdg1ATn0JS2YoJk4bGv8rvDaDc5U0EzZ4cjUhPzeFVg0uw
 SMGBjW53n7hy2XMKwQrwVJs/c+PsrY8/5S9keqptAANTsuN5P0OYyFTVXulRlAn/ZmQs5lCuEz0
 DraQHqeuuz6+BjDzmJr1ptZnFxY+cuioMqXpXPrdlMCPuM8hmtj/KekWXJwMxumwIKFsfUGdI1u
 QyoHI5SgQgyj66JM38IHq4Cwjr2YzMyTk3cOHcjr7QOyfL0oRR1qQi/elhG/uWwsPLAd5ymVcuE
 QQusK3cD3Ja8Q0QXWzWPCVmQgkrArmNGmKjdpR5XuiyqvVDueW11+OHh0v6E9s1YF4vTrU8J1Qs
 iFpHDt9EoTL9OqrRPLbtT4fKaO0sEY5NWjqJGa9jM4wasCaW6MSnz1rbpGwQFJNlFtT97XsWnAd
 Z+xrKgwFVe0ZyaAmt4k5NAsioRl4Uew9VY12ziVGEUP1Mw7Hwsi6Xcox3ifotUCPTgVQKztA67Z
 2GDq3Q==
Received: from fli4l.lan.fli4l (p5b3a086d.dip0.t-ipconnect.de [91.58.8.109])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 74556A4C382B
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 19:41:26 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:46214)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xcoVi-000000001na-0NLE
 for buildroot@buildroot.org; Sun, 13 Dec 2026 19:41:26 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 13 Dec 2026 19:41:26 +0100
Message-ID: <20261213184126.3652833-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] package/tvheadend: bump version to git
 ce500649c6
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removed patch which is included in this release.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/094d7a5b0cf0ac37dde79f0562a2f0f8ce98c0da

 ...se-the-new-lavc-supported-config-API.patch | 99 -------------------
 package/tvheadend/tvheadend.hash              |  2 +-
 package/tvheadend/tvheadend.mk                |  2 +-
 3 files changed, 2 insertions(+), 101 deletions(-)
 delete mode 100644 package/tvheadend/0002-transcoding-use-the-new-lavc-supported-config-API.patch

diff --git a/package/tvheadend/0002-transcoding-use-the-new-lavc-supported-config-API.patch b/package/tvheadend/0002-transcoding-use-the-new-lavc-supported-config-API.patch
deleted file mode 100644
index 41e8c29e07..0000000000
--- a/package/tvheadend/0002-transcoding-use-the-new-lavc-supported-config-API.patch
+++ /dev/null
@@ -1,99 +0,0 @@
-From 2f97e414ebb8469183066350e4d39cd52c38a01c Mon Sep 17 00:00:00 2001
-From: Rudi Heitbaum <rudi@heitbaum.com>
-Date: Tue, 18 Aug 2026 13:55:27 +1000
-Subject: [PATCH] transcoding: use the new lavc supported-config API
-
-libavcodec 63 (FFmpeg 9.0) removed the AVCodec configuration arrays
-pix_fmts, sample_fmts, supported_samplerates and ch_layouts, so the
-codec profile defaults no longer compile:
-
-  src/transcoding/codec/codec.c:122:31: error: AVCodec has no member named pix_fmts
-  src/transcoding/codec/codec.c:134:34: error: AVCodec has no member named sample_fmts
-  src/transcoding/codec/codec.c:137:35: error: AVCodec has no member named supported_samplerates
-  src/transcoding/codec/codec.c:143:38: error: AVCodec has no member named ch_layouts
-
-avcodec_get_supported_config(), added in libavcodec 61.13.100 (FFmpeg
-7.1) when those fields were deprecated, is the replacement. It hands
-back the same arrays with the same config-specific terminators, or NULL
-when the codec accepts every value, so the callers that walk them are
-unchanged - including the supported_samplerates NULL case that falls
-back to default_sample_rates.
-
-Use it wherever it is available and keep the direct field access for
-older libavcodec.
-
-Upstream: https://github.com/tvheadend/tvheadend/pull/2224
-
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- src/transcoding/codec/codec.c | 34 +++++++++++++++++++++++++++++++++-
- 1 file changed, 33 insertions(+), 1 deletion(-)
-
-diff --git a/src/transcoding/codec/codec.c b/src/transcoding/codec/codec.c
-index 6e5d1e3e7..2706df733 100644
---- a/src/transcoding/codec/codec.c
-+++ b/src/transcoding/codec/codec.c
-@@ -115,11 +115,30 @@ codec_get_title(const AVCodec *self)
- 
- /* TVHCodec ================================================================= */
- 
-+#if LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61, 13, 100)
-+static const void *
-+tvh_codec_supported_config(const AVCodec *codec, enum AVCodecConfig config)
-+{
-+    const void *configs = NULL;
-+
-+    if (avcodec_get_supported_config(NULL, codec, config, 0, &configs, NULL)) {
-+        return NULL;
-+    }
-+    return configs;
-+}
-+#endif
-+
-+
- static void
- tvh_codec_video_init(TVHVideoCodec *self, const AVCodec *codec)
- {
-     if (!self->pix_fmts) {
-+#if LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61, 13, 100)
-+        self->pix_fmts =
-+            tvh_codec_supported_config(codec, AV_CODEC_CONFIG_PIX_FORMAT);
-+#else
-         self->pix_fmts = codec->pix_fmts;
-+#endif
-     }
- }
- 
-@@ -131,15 +150,28 @@ tvh_codec_audio_init(TVHAudioCodec *self, const AVCodec *codec)
-     };
- 
-     if (!self->sample_fmts) {
-+#if LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61, 13, 100)
-+        self->sample_fmts =
-+            tvh_codec_supported_config(codec, AV_CODEC_CONFIG_SAMPLE_FORMAT);
-+#else
-         self->sample_fmts = codec->sample_fmts;
-+#endif
-     }
-     if (!self->sample_rates) {
-+#if LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61, 13, 100)
-+        self->sample_rates =
-+            tvh_codec_supported_config(codec, AV_CODEC_CONFIG_SAMPLE_RATE);
-+#else
-         self->sample_rates = codec->supported_samplerates;
-+#endif
-         if (!self->sample_rates)
-             self->sample_rates = default_sample_rates;
-     }
-     if (!self->channel_layouts) {
--#if LIBAVCODEC_VERSION_MAJOR > 59
-+#if LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61, 13, 100)
-+        self->channel_layouts =
-+            tvh_codec_supported_config(codec, AV_CODEC_CONFIG_CHANNEL_LAYOUT);
-+#elif LIBAVCODEC_VERSION_MAJOR > 59
-         self->channel_layouts = codec->ch_layouts;
- #else
-         self->channel_layouts = codec->channel_layouts;
--- 
-2.47.3
-
diff --git a/package/tvheadend/tvheadend.hash b/package/tvheadend/tvheadend.hash
index 6576b4f1d4..d73c478106 100644
--- a/package/tvheadend/tvheadend.hash
+++ b/package/tvheadend/tvheadend.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  7d871f5139c9e0394a304ae8e8c118343d99abd26392ccc73b6e0c9e134762b4  tvheadend-51ec612fa22c4c78b4697e4c262c943da9cbd6cc.tar.gz
+sha256  6158e9e9696aae576d883896689f1b2f09f7587b4b365c9b2b044e37a833f8d5  tvheadend-ce500649c6b57b2e3a17eac0094e7a9723cb2a48.tar.gz
 sha256  bd98338d78a253979b9b3040de83c8a6546de499c9a648b8d2d6dedb891c3605  LICENSE.md
diff --git a/package/tvheadend/tvheadend.mk b/package/tvheadend/tvheadend.mk
index a0ffd89f5a..ed6deed128 100644
--- a/package/tvheadend/tvheadend.mk
+++ b/package/tvheadend/tvheadend.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-TVHEADEND_VERSION = 51ec612fa22c4c78b4697e4c262c943da9cbd6cc
+TVHEADEND_VERSION = ce500649c6b57b2e3a17eac0094e7a9723cb2a48
 TVHEADEND_SITE = $(call github,tvheadend,tvheadend,$(TVHEADEND_VERSION))
 TVHEADEND_LICENSE = GPL-3.0+
 TVHEADEND_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

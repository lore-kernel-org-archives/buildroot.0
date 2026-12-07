Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC35606A6A5
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 15:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=S8BWDMKA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=un3u0/xC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F0D360715;
	Mon,  7 Dec 2026 15:19:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I06KkYWqcBXW; Mon,  7 Dec 2026 15:19:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9016B60619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796656788;
	b=KncSArufGR4Di/ve8ULIfPOl88bAT7opWYFQHQOOPRuphJpSuYdcvNQkgKTq4TPykC6r
	 tJFt2K6PhTMJmzv+Smb9Fg5QmLEvven04bDBYPTU3s7pXYAL+zRiTnEMCoBRSCLa74di9
	 dR8kOXKZlO1McQvfRsPk/CKSSK3BjZi+5xHA1ygbWSEtduVikL1ksoXwzZC3rgfLMFGdj
	 w96zYeU/cH3Z1ppSiKsQwriRGS7xVWm6LqHv+aNHo/FCSbEqPvSYIHs5dVly27BihO30h
	 tFMZGm8USJUU9spg4ElZiDno5bPmfIE22+ojt24kndrNA0yH2XDr3KpfYBLhwvODnzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656788;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nUnprf8cczpj59mM1seq6fqQWPnPThYVGkXmLUEp+q4=;
	b=s6TOw+C/qgvwuLKhEpMCPXauxm7DMzt7AmhjdD9ItpREKHR4BUpR/kioiA8Izb/Pq0Cq
	 +9iabziQg25Agkmxe9PNJjTEIqWzxQIGZR7dafI0CXk4Wf3UpY88v//YaFRuUeTRJBq4T
	 IQP8FYaaZGxfsREhw1r0CiGh8o5rDPewowIGFELWSSqrmBWLva0t+Q6/uCXBv4AOHTEoM
	 5XeQJCtK/6Byni6MPpieBCoIMiW9hECQcnE/1MqVWaEZabV0OmILU+Ta5PVXpzIQ9W/TJ
	 pMaj7/Jxhdu3ZNgnD8OGrr8CIaIaIru2+FdpctXbV1YYY+YMU4/PFfObrImYonIO/0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796656788;
	bh=nUnprf8cczpj59mM1seq6fqQWPnPThYVGkXmLUEp+q4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=S8BWDMKABvtLHMy8UC3Sjquim3H9hcOaKT4nCL2a00cxfD9q4z/AQWva0N7nlJ/lE
	 xSIaVOGat6WFyJ92Ry6EbeCDvvM/rc8dxsMQWusHqIo19VrdxJjM8SXAEXknvWuU/Q
	 ZWULInkL0yVumXccJHH2I1hbPTljEjoMEdHbqgEYFWNjcLXH1wo61oBTDNtHYMvvXT
	 BanFPBqtLt/2a2NxisoGghoPcF7ild1j9FfYXt92TvnmwP8x7HyqWXkqhhg8u+i+vj
	 voLlYdIArTu57vgOHgp+LsTjMEU7Ypmt8TpRBfVze+XFNLBcWx7iAzgXdvV8VS+7ZX
	 BKVsGrP7OPPlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9016B60619;
	Mon,  7 Dec 2026 15:19:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C323A2FF
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:19:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B4D4D4008B
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:19:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5D4ehsd9_0Xs for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 15:19:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 733D240085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=un3u0/xC
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 733D240085
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:19:42 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so39059745e9.1
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 07:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796656780; x=1797261580; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=poV5QskDEpr3rT/o59LV751xbibw+z52ljfjNGl3FSs=;
 b=un3u0/xCq/r/wkdaSQviFC0ratpepC/CCQ8cWd6hr2cfRFXspTQW1F2tHRUn0DNQK9
 r2c9X/c2qMzsgmGdWYwOouIoMNh0q0jRKXN4Kwes9Z8ZzUMJAmsQMIYBSY/2TN0pDBFh
 pzSRReMhtr6zXmHNLI7vEmmwz4Gl3f/pO6ee1n+axUXZhd8RG2ImF8l2a/i00PF3s7K1
 kP2ZqHQbG4d2WIL0jYyHrK/hDBRdpDDAAgGaOm6/JRxIRQLvzHf+WkIyNfyrKuOaBxdj
 PVujFlmj/Pr+URjp+hOZPbsQG8UkF1rGfRgzoQ0hWeMo0wxMl5CRQiDinbmy7yeTIrcj
 JBSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796656780; x=1797261580;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=poV5QskDEpr3rT/o59LV751xbibw+z52ljfjNGl3FSs=;
 b=eXKROadGHzi0MIexwL4Dah2aKVfnMjPbLarADCAa2S/WF8Qm7oEZKQ/BYw0r+HoTwd
 aMTvd/4utCgNgY63//xXCp54D3mNC/zayKUwcpu9rI5Y0Ul3qo2DkYhGiTf0/BSsjB8K
 jW5BaQnpmh44Gueez+nBpJU5mit6FOlLFHCylHA2/E2W8vAgV9Cshvl7DNl6mVYHTW7Y
 cAHX2Nl+4g4BPfq6q+kPvRsbh1Gdi7kAUvs2qBWpSQoZ7Ca4Y78gqf0JuAwYb5Gbrn5i
 yDtKEudohkv0ZJ5+oeDSej3zMPJsf6BpsXzrA/sr+InjBP2tFSrebkjsamrrlFmWw/dI
 J6kg==
X-Gm-Message-State: APuU4Z/mtPPr1/FW9vWbdaEgq8VB0CIFVUQ7I7IAEZn/fZkN8qS6qrLP
 c7hrx54CmGSUwrZWXMMRaSPwyqbjQ+MtMAPFA7427KjFzsB86nMkedlmCCRvjlcG
X-Gm-Gg: AZFdTZdttnSr0aK3nqCP+dasm6SI0D7oUpiLMXtcbWUXbwAtMus24u6O9Pt809wZ5j3
 aWmspQWh9Q3KiLki86CU/g/9EW27MBcQWyqvJspP17lRKa5nyUVhhRfzu59ahfIfN/lfg4TuWgj
 565jFwU0SFLueK4ug2+5ltskbafunE1CtMsY41ByPUyDj8qeDLlbWpf6jyJ3M5LIBzNR23+XGHH
 w1HtTLPRV2ofssdasCUPgJ2jfwNoMUlY9YhKOmBstJgQVPlbgtT4aGfRfx4by3nEHUvTmJBTMhw
 XT0Q8qu5n1mc4PdVHK+dU/XhEeEHWmx0rZixKbyPXDH8roAyg5i4/MtbdqiauEgD6vkvg652W2p
 lPIjXxX7jqXSD3CAXdASYHx36ySf6AdoX/RdSVZ35QYEQuE0dyg+oc6xcZaG9NL3+vg+hQ+uk/V
 WFou75WVrtgQAjfpbfwlMnTEBrkGz+KDwiXrs/XaTGS+85th8z6l+9SpjdVti9iqxF+nHO2j9/J
 WMh1uYXpFM2KwTJ3c9hdRymEsZHOj0PUgGB666YSsr8j8CYqCTpnnXQ/AEFWxkEIbK0UxAh9/jo
 qRsKQ3k9qDwDRpKeBPBIfV+uvU/aVSqkpzHfcajINv18NCLp0tSz
X-Received: by 2002:a05:600c:5253:b0:4bc:541:3765 with SMTP id
 5b1f17b1804b1-4bc05413d2emr18049615e9.14.1796656780154; 
 Mon, 07 Dec 2026 07:19:40 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf17b54f3sm126677875e9.2.2026.12.07.07.19.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 07:19:39 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Mon,  7 Dec 2026 16:19:38 +0100
Message-ID: <20261207151938.3109010-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/esp-hosted: add a firmware build script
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver works only with the ESP firmware of the same esp-hosted
version: it checks the firmware version at startup. Espressif
publishes prebuilt firmware only for releases, and Buildroot
packages a later commit, so the firmware must be built from it.

Add build-firmware.sh, which builds the firmware for a given chip
and host interface (SDIO or SPI):
- it downloads the esp-hosted-linux source of ESP_HOSTED_VERSION;
- it runs ESP-IDF in Espressif's docker image, at the version
  pinned in esp/esp_driver/.env;
- it runs esp/esp_driver/setup.sh there, then idf.py build;
- it copies the binaries and the esptool flash arguments to the
  output directory.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/esp-hosted/Config.in         |  5 ++
 package/esp-hosted/build-firmware.sh | 68 ++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100755 package/esp-hosted/build-firmware.sh

diff --git a/package/esp-hosted/Config.in b/package/esp-hosted/Config.in
index 42e1afa8c5..22cbb8f327 100644
--- a/package/esp-hosted/Config.in
+++ b/package/esp-hosted/Config.in
@@ -12,6 +12,11 @@ config BR2_PACKAGE_ESP_HOSTED
 	  busses that is selectable. It is compatible with recent Linux
 	  kernels (>= 5.4).
 
+	  The driver works only with the ESP firmware of the same
+	  esp-hosted version. build-firmware.sh, in the package
+	  directory, builds it with ESP-IDF in Espressif's docker
+	  image.
+
 if BR2_PACKAGE_ESP_HOSTED
 
 choice
diff --git a/package/esp-hosted/build-firmware.sh b/package/esp-hosted/build-firmware.sh
new file mode 100755
index 0000000000..d0e1d382b9
--- /dev/null
+++ b/package/esp-hosted/build-firmware.sh
@@ -0,0 +1,68 @@
+#!/bin/sh
+#
+# Build the ESP-Hosted-NG firmware for an ESP chip, from the
+# esp-hosted version of this package. The driver works only with the
+# firmware of its own version.
+#
+# It runs ESP-IDF in Espressif's docker image, so it needs docker.
+#
+# Usage: build-firmware.sh <chip> <output-dir> [sdio|spi]
+#   chip: esp32, esp32c6, ... (see esp/esp_driver/network_adapter)
+#   sdio|spi: the host interface, sdio by default
+#
+# Then flash the firmware from <output-dir>:
+#   esptool.py --chip <chip> write_flash @flash_args
+
+set -e
+
+usage() {
+	echo "usage: $0 <chip> <output-dir> [sdio|spi]" >&2
+	exit 1
+}
+
+[ $# -ge 2 ] || usage
+chip=$1
+out=$2
+case "${3:-sdio}" in
+	sdio) interface=CONFIG_ESP_SDIO_HOST_INTERFACE;;
+	spi) interface=CONFIG_ESP_SPI_HOST_INTERFACE;;
+	*) usage;;
+esac
+
+version=$(sed -n 's/^ESP_HOSTED_VERSION = //p' "$(dirname "$0")/esp-hosted.mk")
+work=$(mktemp -d)
+trap 'rm -rf "$work"' EXIT
+
+curl -sSfL -o "$work/src.tar.gz" \
+	"https://github.com/espressif/esp-hosted-linux/archive/$version.tar.gz"
+mkdir "$work/src"
+tar -xzf "$work/src.tar.gz" -C "$work/src" --strip-components=1
+
+# The ESP-IDF version esp-hosted is pinned to
+idf_tag=$(sed -n 's/^IDF_TAG=//p' "$work/src/esp/esp_driver/.env")
+echo "$interface=y" > "$work/interface.defaults"
+
+# esp/esp_driver/setup.sh uses the ESP-IDF of the image, at the
+# pinned commit: it only patches it and adds the esp-hosted Wi-Fi
+# libraries.
+docker run --rm -v "$work:/work" -e CHIP="$chip" \
+	-e OWNER="$(id -u):$(id -g)" "espressif/idf:$idf_tag" bash -ec '
+	trap "chown -R \$OWNER /work" EXIT
+	cd /work/src/esp/esp_driver
+	ln -s "$IDF_PATH" esp-idf
+	# setup.sh applies its patches from esp-idf/../lib
+	ln -s "$PWD/lib" "$IDF_PATH/../lib"
+	./setup.sh
+	cd network_adapter
+	idf.py -D SDKCONFIG_DEFAULTS="sdkconfig.defaults;/work/interface.defaults" \
+		set-target "$CHIP"
+	idf.py build
+'
+
+b=$work/src/esp/esp_driver/network_adapter/build
+mkdir -p "$out"
+cp "$b/bootloader/bootloader.bin" "$b/partition_table/partition-table.bin" \
+	"$b/ota_data_initial.bin" "$b/network_adapter.bin" "$out/"
+# The same flash arguments, without the build directories
+sed -E 's#[^ ]*/([^ /]+)$#\1#' "$b/flash_args" > "$out/flash_args"
+echo "esp-hosted $version, ESP-IDF $idf_tag, $chip, ${3:-sdio}" > "$out/VERSION"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

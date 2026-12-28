Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD71606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 17:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P8xmrJyz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIYIERE+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F86140411;
	Mon, 28 Dec 2026 17:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N63opYuNpCMa; Mon, 28 Dec 2026 17:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8076340422
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798480599;
	b=BBm08qERMipnq1CZqBjjI5p9FBsPae0/7JFhqafgNX0LwmkLvw7thLAX9OG1Zytz2N6p
	 GXS7P1RBzw9Rqk8BDgSpIJeSuFAg1Cco4BWVk+gG5L/9lnB7x/VYeV5jorEGt3r06UUsd
	 KxtMpME9L2pftWWWjux3Q1B2XhbSGzWyNkY5cb72vgl7Y5jBlzsGhdd8+J9JmIQxjNyhR
	 CR3RCIZBWQDIAWtSx1xzAYykWCY5qv8DIS0wm+CY/RdjZmLDkYwFDLUu3lsbos8XbIdpe
	 cKTLwViVDSG0kyQ7kWvh6Vo7QQd88S3xtVFp4k55uSetrmbIm7wEg8KJySNRA3Kw04w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798480599;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=RzrznsKFWZ1R34GOIpHnv5P8xNnG4Ahfh4PMbtYAu+s=;
	b=VdPLv4WLGLILTQmJ/Vf0Hae7zfgE3Qrmdvxc3isyTB5cQxj9DgJjkPfGTTFaqEfm0Izz
	 kLenpb/3UTtDlYkJ50IqH1NSNRMq1u6NcaE1+OahUZBGLkpWwMO8T957jq35nyXLMyJAW
	 BIbIWK+rnOH8PF2AJQXuioa1GlsHNw8Px3wOrdBt8fltuIpEBvyo3fwHJoBhKVUKQqiq9
	 SoouvJlEeKAwHe36W8A377PFOXgQTiKUOgIxCzZeyvxmbefaqG+VhkBtdrbxVW47NBIte
	 U1LLu1h4s/kwR2umwNJRyVHdhERQiD89zpaJeYFQs04qcethzfyt38d2gUZ33uoAWBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIYIERE+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798480599;
	bh=RzrznsKFWZ1R34GOIpHnv5P8xNnG4Ahfh4PMbtYAu+s=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P8xmrJyzsJbXuuhrCIDX7v39DCSCpQXW1cP0gti14YBWCIgkbtIcamHGzYBuIszeK
	 oo98PlaEgknQbJv0T/1ueT5fg/K2Kz/9nE4KMcDAmpm7nGvkrNcusKZ/O1SEwfVgc/
	 h1ut/MOz7aWQBQIFqOOaI13qinefG48BYD+Gldb+3YDq+JDT1gv8qicCChhh1gfR4w
	 22kc0IWclIdg9lPBS+PsWZzvVuL+9s079Nr2aDlGbbgLa0/L2cwSMKaQ4SnC9ys4um
	 zdurx+/HL9oV6dtb4yysW8iu+byvvao/OGVOv43HYeV+v/TkAk3Uzbysx163rhkTXi
	 7n0C2nLuJs7aQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8076340422;
	Mon, 28 Dec 2026 17:56:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D007B3C4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:56:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C22B240422
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:56:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yuvJONICXZ_A for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 17:56:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BCE1D40411
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::831"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::831; helo=mail-qt1-x831.google.com;
 envelope-from=william.sherrer1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=SIYIERE+
Received: from mail-qt1-x831.google.com (mail-qt1-x831.google.com
 [IPv6:2607:f8b0:4864:20::831])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BCE1D40411
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:56:36 +0000 (UTC)
Received: by mail-qt1-x831.google.com with SMTP id
 d75a77b69052e-5607159eb85so67500571cf.3
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798480595; x=1799085395; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RFlGnny/j8skbeZNoLQqr+Y4oRJIpPk4YekEFzI7TOs=;
 b=SIYIERE+6DDtARlcp3/wf250jJ1FKzg+iKSZ1qI13aY1D+vSnuCTRyWkhPV3SYN7E4
 TWKVxxtJZh3K9FsCQzgeYrB+n+k2bqBgwxrjUdeCuvlPq65KTW2ZWcayWu6QD3ulKRBI
 RmlBa1s4D4dcBC50aZbPZ26QcIJYKiroSWvXiDbZIK5IHZBgZE5AzjqRsDIl5Cpp8xhy
 mcO66rGEFUYM8Gq38ODTL/xXX6VIL8yHC9tquYtxGn4DTVA3ZuC14uIBFe4VVPiAOKe4
 3z+xqulx3NgZyguDZ4jRKBpCHG8FFdutq6zgDdDI2nO/nI85c82SsP2seqY8r0xrJlje
 4swg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798480595; x=1799085395;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RFlGnny/j8skbeZNoLQqr+Y4oRJIpPk4YekEFzI7TOs=;
 b=oZWExu9Rp7nhIX8zYAnvWXX0hOJArnDNJbmGyO1+OusYd7EQipOtAzNk6Xc9UD3pqe
 +0BW9k2mqSmxvTWt7ZCH+lGglQduTaNEHj+UHHiDIZSBu/ZhrSTTsSYgG/XRJ89fvEKX
 Y9fY6K8Wh90YQndo2v5s8srTKeUR82Ltk8v+HBzt38sA6yjWHWXra582drI6456Dm3M2
 hflpz88IqwZ1/La0cgKUEuhgRBloCurOzKgmZjKirb+sRsAEAOY4pqkzEFUfRzfgYdSe
 Oo5XuClQE5j7hMTVM0TbM2SjgVMtJBvQ2iWXwgiHZZs3KkeMEi6qmjb79ajlC/CIP8rv
 APVA==
X-Gm-Message-State: AB4q+uGUAETKEQpI4tlRb7nWmIEu4SpGFj/eETXwMaAw6av184Ar0LjR
 FGqntgrCaTwtyuo3ED6eYA603uPFeb+Ek0JT0vNDjRUcWhUCn02dgECCCR49sg==
X-Gm-Gg: AZFdTZfn59qE3IFjhndMNTu18xS151PrrcQWx4DWRAu6zzP5GmrxYIQQgktpvDfYYMY
 3xhPmhuGFmY2IB7UqTZUCcfQdUMfEj8DUQt+1VQBMlZyNr3WmhN9F7LfF4w3LJATdOEb6YO6k1x
 dhOq3ls+VeTuHHZxcs7wgtsDwmWJFgkKupuHgBjtn1x0rv1y9xgmZMPlBJ0U+UdqOpj3IACzgru
 +YfolVmDJo3PeBUrtjbk5Z9eZ1+bN1hRQbutBbWHHSw4qQPd2so8BHtKoYDMFGpdJP02DaT11Yw
 2TimMSvtuSv+1rQ/ian1w8BnNXhKeKbCAPqV7Pn6AkgPmoQ6/miOdUpycIu00+cRCnV7NAK91LQ
 ZZOqpom4PDCIanhTrT/YdrMGCJxVEAxoUWxgnkWdFULmbj73nPuLDPbd4pa4jU8pagEi7/TDoLv
 hb3Cdr2kDMpv+ofq94OnIBOdysTyyTj7epnoD58CQruEaIwSMAWo2JMwB3WxBTQPDIXvgrTSxWN
 zwS96XTjlqfo+7opdHlD060zI1rq8CXjJA0srE1KYC9j9+YdpH2JisE46eU6lXjxYG7h04RWRVC
 G56FGj+RxnHQovON1un+TryXVyHzfUHD4ytJtJAPE+NVi25p6dGPuSd8oQ==
X-Received: by 2002:a05:6214:2525:b0:926:4ce0:2a27 with SMTP id
 6a1803df08f44-9264ce02a89mr379551406d6.8.1798480595088; 
 Mon, 28 Dec 2026 09:56:35 -0800 (PST)
Received: from scooby.. ([2600:1004:b0c1:a9d:275f:683c:8fd6:f4b3])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92479c8e698sm229000446d6.39.2026.12.28.09.56.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 09:56:34 -0800 (PST)
From: William Sherrer <william.sherrer1@gmail.com>
To: buildroot@buildroot.org
Cc: giulio.benetti@benettiengineering.com,
 William Sherrer <william.sherrer1@gmail.com>
Date: Mon, 28 Dec 2026 12:56:14 -0500
Message-ID: <20261228175614.3709502-1-william.sherrer1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260312173714.1428063-1-william.sherrer1@gmail.com>
References: <20260312173714.1428063-1-william.sherrer1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/1] package/pkg-cargo: add support for a
 crates.io mirror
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cargo packages are vendored at download time with the "cargo vendor"
command. This always fetches crates from crates.io. On a network without
internet access, a package that is not already vendored could not be
downloaded, even when a local mirror is available.

"cargo vendor" ignores crate source replacement unless
`--respect-source-config` is passed which means a mirror configured in a
config.toml has no effect.

Add a BR2_CARGO_MIRROR option, similar to BR2_GOPROXY. When it is set,
pass `--respect-source-config` and the mirror URL to "cargo vendor". It
defaults to an empty string, so nothing changes. The URL is passed as a
variable in PKG_COMMON_CARGO_ENV so that Python or other packages that
vendor crates can use the mirror too.

The mirror is defined as a registry rather than a source, because cargo
rejects two sources with the same URL. This happens when the user's own
`~/.cargo/config.toml` already points to the same mirror.

Signed-off-by: William Sherrer <william.sherrer1@gmail.com>
---
Changes v1 -> v2:
  - replace the ONLINE variable, which does not exist in
    Buildroot, and the manually installed config.toml with a
    BR2_CARGO_MIRROR option (reported by Giulio)
  - do not pass an empty argument to cargo vendor when no mirror
    is used (reported by Giulio)
  - drop the documentation patch, there is no config file to
    document
---
 Config.in                           | 18 ++++++++++++++++++
 package/pkg-cargo.mk                |  5 +++--
 support/download/cargo-post-process |  9 +++++++++
 3 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/Config.in b/Config.in
index 208aa476da..836827b5ac 100644
--- a/Config.in
+++ b/Config.in
@@ -346,6 +346,24 @@ config BR2_GOPROXY
 
 	  See https://go.dev/ref/mod#module-proxy
 
+config BR2_CARGO_MIRROR
+	string "Cargo crates.io mirror"
+	default ""
+	depends on BR2_PACKAGE_HOST_RUSTC_ARCH_SUPPORTS
+	help
+	  URL of a crates.io mirror, used instead of crates.io to
+	  vendor the dependencies of Cargo packages.
+
+	  Both index types are supported:
+	    - sparse: sparse+http://example.com/index/
+	      (the trailing slash is required)
+	    - git: http://example.com/git/crates.io-index
+
+	  Leave empty to use crates.io.
+
+	  Dependencies from git repositories are still fetched from
+	  their own URL.
+
 config BR2_CPAN_MIRROR
 	string "CPAN mirror (Perl packages)"
 	default "https://cpan.metacpan.org"
diff --git a/package/pkg-cargo.mk b/package/pkg-cargo.mk
index af8d925e17..08ad800363 100644
--- a/package/pkg-cargo.mk
+++ b/package/pkg-cargo.mk
@@ -23,7 +23,8 @@
 BR_CARGO_HOME = $(DL_DIR)/br-cargo-home
 
 PKG_COMMON_CARGO_ENV = \
-	CARGO_HOME=$(BR_CARGO_HOME)
+	CARGO_HOME=$(BR_CARGO_HOME) \
+	BR_CARGO_MIRROR=$(call qstrip,$(BR2_CARGO_MIRROR))
 
 # __CARGO_TEST_CHANNEL_OVERRIDE_DO_NOT_USE_THIS is needed to allow
 # passing the -Z target-applies-to-host, which is needed together with
@@ -179,7 +180,7 @@ $(2)_DOWNLOAD_DEPENDENCIES += host-rustc
 $(2)_DEPENDENCIES += host-rustc
 
 $(2)_DOWNLOAD_POST_PROCESS = cargo
-$(2)_DL_ENV += CARGO_HOME=$$(BR_CARGO_HOME)
+$(2)_DL_ENV += $$(PKG_COMMON_CARGO_ENV)
 
 # If building in a sub directory, use that to find the Cargo.toml
 ifneq ($$($(2)_SUBDIR),)
diff --git a/support/download/cargo-post-process b/support/download/cargo-post-process
index b0e59ad74d..8937c6b593 100755
--- a/support/download/cargo-post-process
+++ b/support/download/cargo-post-process
@@ -31,11 +31,20 @@ post_process_unpack "${base_name}" "${output}"
 # Do the Cargo vendoring
 pushd "${base_name}" > /dev/null
 
+# By default, "cargo vendor" ignores source replacement
+mirror_opts=()
+if [ "${BR_CARGO_MIRROR}" ]; then
+    mirror_opts+=( --respect-source-config )
+    mirror_opts+=( --config "source.crates-io.replace-with='buildroot-mirror'" )
+    mirror_opts+=( --config "registries.buildroot-mirror.index='${BR_CARGO_MIRROR}'" )
+fi
+
 # Create the local .cargo/config.toml with vendor info
 mkdir -p .cargo/
 mkdir -p "${CARGO_HOME}"
 flock "${CARGO_HOME}"/.br-lock \
 cargo vendor \
+    "${mirror_opts[@]}" \
     --manifest-path "${manifest}" \
     --locked VENDOR \
     > .cargo/config.toml
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

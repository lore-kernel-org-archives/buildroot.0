Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F42606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d9FsMGwe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZv/DzFj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04131807E2;
	Tue, 29 Dec 2026 13:47:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2V0O3ooElXYA; Tue, 29 Dec 2026 13:47:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E487280A87
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798552076;
	b=bW3MZKMnKvQbhDy+hPQmTQ4+10HV8SbnLH2Qy2lAqNlRsH32btzsQGOX6KXGU5ulZK1Y
	 WMMiNvZRf1bsTSdDlW/ZHU31C68XHUyjLUS+UwyrTFB/M5kaw6a36dpslR8K313qXimQY
	 caRceCg5HCilOlbA/2WYHyR5PzScIu0VrHU5jM95Zz3NtaeBJ8PElshrJNCWD5sMeJwb9
	 lEEbtAjJP0b7N5h732w8OzZ/8pg7BpEyM7jGRPyBd9P6GJZNCAGwyZjkx5yFlSwzETTjr
	 1JYlcO+ryWOvuHAjM64PMhbM69ptW6GIQqf1Eu9sBO5htSxohAdkw2tShiavveEeD2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=wiW9Ol9ZIAcJjUtogS/wY4Gx2hxMwauwWBfsXgSuVcw=;
	b=Oa8T6NcbiuKktU0ZYqOhg7pYj0jFrpsRr24OZpB30p7zYaHRBmYCo93ufpfKVi6oliDF
	 0yX3rl7oNaxy7xhPxHRQ/WBlV0Ns9Y3sKnG3zYe0O5Jdk4XMLNyps9TbXUA6dg0FHNpdz
	 4QFImS4kB8XgBmfvTwS82AtUyKTj2drj+b6aUvosBYEFnjre1LqRpuEtfjlVBw8AZub2P
	 g8p9zwowl+1kBTaCzzmd0zOKyNx2Vmhb6ncv9HzRiGIs1ZT2bEIa3STBKYJ10Qs7pJB8b
	 7BO8J8KxrgVwG1MZqc5AyR9qKLvJ9h4srcSEvhpAAnL9YylZQsjqkqyxhU0byNnvlAA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gZv/DzFj";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798552076;
	bh=wiW9Ol9ZIAcJjUtogS/wY4Gx2hxMwauwWBfsXgSuVcw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d9FsMGwe/eMKd8NDm033GHbEMlCW6SYksMTJpi2aY27Ns3D/vtoUlcL7vU32JRBjm
	 ZLBcisDn15XUK6yXS4NwbTMCsCMJGZwk2PBLkG+qomhSJN6/uou4HQoXnIwbkdBtdA
	 TgSzN/8vVI790l9/2jNWAVBe206GljEmPQ0fcPSNpPsHVA8xDYU8otQgloaKP2rWld
	 LOfuWDMiCHBCWDhWxf/H42Lx+6T/4jHXMT226j9QFDO5BX1z0VKTh4nM7rPNP52G8Y
	 sYeLgC4ynHEmBxToLPh25EhvqIsPcRceg0IE2Y3+r8gW9IHlIrNO09tC1QVSx3i7EB
	 ZylRXh5EV+3Qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E487280A87;
	Tue, 29 Dec 2026 13:47:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 082361A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:47:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ED9D5809B1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:47:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0vcLoUJyzhN8 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:47:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E424D807E2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::112c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com;
 envelope-from=william.sherrer1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=gZv/DzFj
Received: from mail-yw1-x112c.google.com (mail-yw1-x112c.google.com
 [IPv6:2607:f8b0:4864:20::112c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E424D807E2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:47:52 +0000 (UTC)
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b92735a6a5so47697467b3.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 05:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798552071; x=1799156871; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C3NvRfpGuzJyl9j0X442PEP1AOAcb6LH6DhrseBuiBI=;
 b=gZv/DzFjw2Hd4Ckewh3dMTzTys4gdtOZAeixseaEI7Ffq1YetFND1NphQyjKuqsxHJ
 K8jslz8hLegeg8xC3Pf6nz9DooJ0uxrbm6QwVUQHOxKyLGLi9NzQQemN86nSBI9CxTKV
 b3lO05GHOUI0WZ+PRfRF2BSZwEVmDzBCr1g42RG7QWrHCijQCKfnOC7CZ87VAmRn6LwB
 rHzD6o6740EJkAJ09EugQbmWKLidSb2KlQJG8w6eZII+6o52MKcOrJgTQujgTMsgzMeg
 Podo0KfuNLpIQ+HnQ4khxZS12WDpfkPqX5vtRCVR5/zaYxgi0n5upHOoLULszpRNHNo/
 406Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798552071; x=1799156871;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C3NvRfpGuzJyl9j0X442PEP1AOAcb6LH6DhrseBuiBI=;
 b=rnpL1d25SbEZbQy32LvJlGEbSmEYHF6Xpl6ENOntIxTKzbYxsBEL7d3xYX2fzhCutz
 4LSTbXsnjtCoyjDofgPcEtdWH3M9+6UZGXMfFtU870d8FZ5QqR9V69rOGh9ovEhiHS8f
 79CEXYadMuMRT6LJLRPoKeJRAnIFBDSHsJJow5l4+A7lbNfRNkC2ufh4BsyIGwyl357T
 9nH0wDGPHk370kphEWWHoTSkj63CGCq3hvOE2mSoFeZ4ZF5zZGy+LElK7uK185c14do2
 yKslCXSphVQC+eA0r80e41B37YwmUoXsu1TAJddix5/FvbnPpiyDvjVm6bO3gPf3Jsvz
 JvfA==
X-Gm-Message-State: AB4q+uFhYMDf9B9grWYsi2Y4mkEbhizQ155EFo5/Dudco6I5bstzR+1A
 XijqDFkd0vS9evlwk+9TDtb7S2zUXmsIicGiBelygEcmGwS9bsm1kO8vDsLAiw==
X-Gm-Gg: AZFdTZcuQc8q0BEH8b3k77cPKPrkX++PgYoz4cV+HAx988BlPnL0zSibxK8DWLRrdv3
 4m+ed7x+Fx6a8y2i4oVJB9/j1Ps1grMHEQzsHM0ZchCrSQzZSPwbFoouEKmk3tRIL8dLtZg9tF/
 jgvkZ9CJdeYWxirhsejy6IISOVJmXAqfGWQ338MRW0jw7B1cLOiLAm/hskpT6Wnr3vAcVEzQnFw
 4oaroHBhHbwWls+F4BbA0XPN5Bw70RA3MDy8ZPbf1jyl+xKJqDekvnevXJ1aRRMgGkWxTDAEJ23
 rUvY0zd4woR0JyjyyFNTnrWf/5fhiqt1tlNwtKwqaNXzuWy9twy5mqhRsKCMx4Olf/5Ct9dETRF
 yHMdDZ8rOTNCjPlXon2OuN0RwTnzdy9wjuhsOUHp6+A+0DwJZtoqFHoALYbNWBsCERq6UPFK3p+
 XNdvvqU9mGgqlTL3Fh7N/AowCRQ/1RYT+/8lQQLpTClSo0ZluKuHig1jPkOsLZ/7hQE4cBi9E0X
 y6prSakxoWIo7xRKZ7B64JR2fLQ5CsecNrW9SJtnfTq9ABiYZOwf3386wbJpFQI/nbp2OMa/jV3
 iIWa7wT+gBhbUJpSb3U83WE5/VvPx1rPseQdeJvZsQxjc9qywfnrUWMN5+g=
X-Received: by 2002:a05:690c:f8f:b0:8b7:cd4f:ada0 with SMTP id
 00721157ae682-8b919262fb9mr74844947b3.23.1798552071267; 
 Tue, 29 Dec 2026 05:47:51 -0800 (PST)
Received: from scooby.. ([2600:1004:b05f:388a:20ce:fc17:fbb3:2dfe])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b90024d6besm116150337b3.28.2026.12.29.05.47.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 05:47:50 -0800 (PST)
From: William Sherrer <william.sherrer1@gmail.com>
To: buildroot@buildroot.org
Cc: giulio.benetti@benettiengineering.com, thomas.petazzoni@bootlin.com,
 William Sherrer <william.sherrer1@gmail.com>
Date: Tue, 29 Dec 2026 08:47:31 -0500
Message-ID: <20261229134731.972453-1-william.sherrer1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228175614.3709502-1-william.sherrer1@gmail.com>
References: <20261228175614.3709502-1-william.sherrer1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 1/1] package/pkg-cargo: add support for a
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cargo packages are vendored at download time with the "cargo vendor"
command. This always fetches crates from crates.io. On a network without
internet access, a package that is not already vendored could not be
downloaded, even when a local mirror is available.

Cargo can use a mirror instead of crates.io, which is called "source
replacement".

See: https://doc.rust-lang.org/cargo/reference/source-replacement.html

"cargo vendor" ignores source replacement unless the
`--respect-source-config` flag is present. A new source is usually
defined in the config.toml, but this commit uses the `--config` option
to avoid installing a file during the build process.

Add a BR2_CARGO_MIRROR option, similar to BR2_GOPROXY. When it is set,
pass `--respect-source-config` and the mirror URL to "cargo vendor". It
defaults to an empty string, since crates.io is the default setting. The
URL is passed as a variable in PKG_COMMON_CARGO_ENV so that Python or
other packages that vendor crates can use the mirror too.

The mirror is defined as a registry rather than a source, because cargo
rejects two sources with the same URL. This happens when the user's own
`~/.cargo/config.toml` already points to the same mirror.

Signed-off-by: William Sherrer <william.sherrer1@gmail.com>
---
Changes v2 -> v3:
  - reword the commit message (suggested by Thomas)
  - add a link to the source replacement in the config help text

Changes v1 -> v2:
  - replace the ONLINE variable, which does not exist in
    Buildroot, and the manually installed config.toml with a
    BR2_CARGO_MIRROR option (reported by Giulio)
  - do not pass an empty argument to cargo vendor when no mirror
    is used (reported by Giulio)
  - drop the documentation patch, there is no config file to
    document
---
 Config.in                           | 21 +++++++++++++++++++++
 package/pkg-cargo.mk                |  5 +++--
 support/download/cargo-post-process |  9 +++++++++
 3 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/Config.in b/Config.in
index 208aa476da..3dc93c2e5b 100644
--- a/Config.in
+++ b/Config.in
@@ -346,6 +346,27 @@ config BR2_GOPROXY
 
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
+	  See:
+	  https://doc.rust-lang.org/cargo/reference/source-replacement.html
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

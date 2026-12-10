Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2EC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B4UVkvYB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiPCxlci
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A792F40BA7;
	Thu, 10 Dec 2026 15:10:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NwmpGCSJ66wE; Thu, 10 Dec 2026 15:10:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A148840B8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796915433;
	b=iKMJdPCpZlPD+akQ7QUbZQwZ79oy6WmvQVcwlJmLthdqdhx4LeuRRIcRbFDFKucXJUuV
	 gIy8eAtpsHhgkUFxK2f9YA/XFMwI/9EVamxBuF5nCmbhsYRtWqWwWxjdJQKmRJ5dbYSJn
	 JfxzLBj3h+9xTWN/DDcejp8nN8n+Rwtj4vnQJvoCxVfWR7xlgxmS5kb5gAJk9yL5wm6vu
	 Kb1cybpP/N1iLKBZvSZ2bIrgF3MfiTTsdA8Ue/WNex7mtI7lltx6BcGmxhulH+Fsstpse
	 jQsLeo9AaEXPqShS4qIeGibiWQ454hyCtXLdSBxkSmZQBKURxHdlTrH20WMtmIPfpWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XnwSDbGKTnwyEAGIc6Zd4tK+Uo5o0Hym/eB9MMp+wLk=;
	b=sgGAySYtaCDEkZwZONGRy34y8TGEt36y4vRuvvhu4vGq6LJI0Wa42gq+vHgov6M3rE0l
	 KFGWGbm81m9uyEDy4nmx9MbFZ+8xU5PFzmj+4GlAgwNOoqxucLe2wLyNrM6Tmb/a7Tbs9
	 cspO/EdGYNv/o6uljqvRdxkJMs/zLSZPkhLfUjFkq4VDy+E+yPOdPY4lqaUHn6eXNC7Ak
	 XoPhuwiU6uvSNNWleFXym50mJ/0Bpk1xnam8DPcMzn71+yQi4ITJcE2/m0clcITOZYFF0
	 xEujBn8KGsCDurAwmf/dZO/1TC8ocSFOsQrf83TsIHnmRhgS0L40pperdFqsMY/iF2g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796915433;
	bh=XnwSDbGKTnwyEAGIc6Zd4tK+Uo5o0Hym/eB9MMp+wLk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=B4UVkvYBCZBAlCppeT6AhPXnHEB3kYcuGWnijCJi4o42rjJOsHcBbfvTv6t/33Pdj
	 vqt+JUOekmab4qxqrX15l6q18r3JXxeph6uM3AD4qpHfDrtebJBlptU2tjYO3A55Hf
	 yOkWT7XwMJj9cqoj20yCrnQDzAZSYdZYdkbWtP/2olVzK9d2yqxNq03xpb2cZDcYqL
	 NehnwS8ja5J7McMuchYj9nCSd/36x2Ge9H30sb5/HSsCzvmIlrICC2xROgguN/LpWg
	 bZ5HZzyTaYaWqSlJRJk4pyb0VpE67vbNPuQ3LbOnvuYCAZUKghzFGf6MVpKodZj/hc
	 0pd5+NsBswgHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A148840B8F;
	Thu, 10 Dec 2026 15:10:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 59D99426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:10:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4BEC0605D2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wt2lHayDeR2h for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 61D0260A9C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=iiPCxlci
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 61D0260A9C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:10:27 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so22648305e9.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 07:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796915426; x=1797520226; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hJ7vH6mbGCFsSi7M0P4JkLJ1tSmZbNG7X3UQ3PkMz9M=;
 b=iiPCxlciJNXBmEBGIuhVqh9XiLGSTDoFfgbyrAOf3Qjs4Rs5fDC8/luUisuZkjMP97
 p0VwMzUmkKNgtlTvAIia6pyRMbhitwgL7eW1Ud8o8deuZy6geJBsbkt1OA9uSBIjxOrk
 p3fHJHDWuN/9FlaLUuG47Th2dFGaGMWJzoEVC0Zjoggzwzz/c+Y3+u4b59TsmRWzztsQ
 6M5VmJ08VtR7WW2SF01zygpYvyLt7P4Ejpcej9vhIq4/nYfGpziF+nHbr/HeQC/RW1PV
 RZfbyiZXair4gC+a2ANayk2/onx1roYmgsap/cq//OLekd882h3hXEDtHkvCvy6ELoIA
 lZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915426; x=1797520226;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hJ7vH6mbGCFsSi7M0P4JkLJ1tSmZbNG7X3UQ3PkMz9M=;
 b=IXm/A1S9lE+Cw3S34ogW0xw1mOHiarr23QeG85ez6mbIKNj6wTSOJqWxkvQbZXxB/2
 xNWvZ9yUJrGo6goLl4gmCnwm3IhfihmCQ2rtmLNC/ZYORZPh//U3FZeVFBAT8648SsGN
 PYDowcwa4J2hnLfxNYuOo6pIcKlpGHBXorfo8oxO0H4daDTiWqENkVf45KS9mnFa0gWj
 1CkmJpjMbEZ6O/Ia1JOUhHcCCDu7gxDRU87VxGKgXvbvZhuCt9hsi9YiSjHIx4l3SRbj
 ipM6ul2DpkyJpOQCNm9wBp9UyxR9Ol1lfJgYiaF3SUoVubX6t8994zaWmbFeG3XeZVA2
 D8GQ==
X-Gm-Message-State: APuU4Z/y9vyhmzlARNOCHfOKie21T7lLB7T36Zj2O8pSMn6d5hrLJgCo
 q4sjiKdTmDqHcRSA1CMJbj3i6ZuRLEtXGIF0Y1CuYp4UhGPMvZDA5m7blMXRvAYoNyk=
X-Gm-Gg: AZFdTZcEm3rs2omR0CPLz78oojagNsswi74TF6IzmX3a0oqC+tybpKwqVpN7GkCCWhf
 I9tRtPI1EGl2ymobv3ho/2ANdPFWJCkQ6FohOk2IMsTPtsRMlZR1qXVJ/YpHEEUWOH+owEE8De8
 sqkA/Dk7DZjnqSIUnwYI3DmcKze5DsLrNbeMxlchkNgXrAASeBrtKmKCkxgjKJhx2Qy9u2Gtwbh
 Hi7Q0RO16TfEOnXrpTeLx5mZBYKk64xObOSE3uoNEf7WAirtwxK0REAMjybsdAmhdSE1gkAptHF
 ZxG2/1GzRw3C3Q0YuJBZe6OnZ7X2IRHzT1/PY5MoRYYfARdl370rdlU06ykwMcI9hkoQh7sA7Nc
 bV8O3vgRABF4ah6RA75XGBUlHqaEdcz2qCmroRYpcJvUwjSCl20JRK/RtsgtxRa7ZqnZBQ+wXvS
 L1op+63opZEFMiUgC+RjKhegW+sTU0B45OZxsVqdJUPS0Kf2k3fuPVl5vbz8r0a43QG24P8th6m
 N4VEAjmmqdfLy6BgX4GODT0eFS3OZKlN6zY62aHXtqZ24aFTuKzUBsPKrcPnMp+MJTbWOilSAOr
 TMB7p/8o/MEE8tx9hmr/GuqHBm634mHGSvkT9r/K/9PTKD6VffIdkd++usFrAaNUOjXO6x7p
X-Received: by 2002:a05:600d:a:b0:4bb:65ed:b55c with SMTP id
 5b1f17b1804b1-4bc0ed5d78amr99566365e9.33.1796915425903; 
 Thu, 10 Dec 2026 07:10:25 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc19de62e7sm62908995e9.1.2026.12.10.07.10.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:10:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 16:10:22 +0100
Message-ID: <20261210151022.2419640-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210151022.2419640-1-angelo.compagnucci@gmail.com>
References: <20261210151022.2419640-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/python-matplotlib: bump to version
 3.11.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>, Bernd Kuhls <bernd@kuhls.net>,
 Julien Olivain <ju.o@free.fr>, James Hilliard <james.hilliard1@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/matplotlib/matplotlib/releases/tag/v3.11.2

Matplotlib 3.11 lays out text with libraqm. Build it against the
libraqm package, with -Dsystem-libraqm=true. Without this option,
meson downloads FreeType, HarfBuzz, libraqm and SheenBidi at build
time.

libraqm needs harfbuzz, so depend on BR2_TOOLCHAIN_HAS_SYNC_4 too.

Matplotlib 3.11 imports QtSvg from the Qt bindings, so the qt display
option selects qt5svg. python-pyqt5 then builds its QtSvg module.

Also backport an upstream patch, to fix an abort at exit. Since
commit 4182f19d50 ("package/python3: bump version to 3.15.2"), a
Python program that imports matplotlib aborts when it exits:
- matplotlib keeps its enum classes in a static map, in
  src/_enums.h. The map is destroyed after the interpreter is
  finalized.
- pybind11 checks the GIL on each reference count change when NDEBUG
  is not defined, and Buildroot builds matplotlib without NDEBUG.
- Since Python 3.15, this check fails once the interpreter is
  finalized.
The upstream commit replaces _enums.h with py::native_enum, so
pybind11 owns the enum classes and nothing is released after
finalization. It is in matplotlib main, for 3.12. py::native_enum
needs pybind11 >= 3.0, and Buildroot has 3.1.0.

Also add myself to DEVELOPERS for python-matplotlib.

License changes:
- LICENSE/LICENSE: unchanged.
- New files in LICENSE/, for the bundled code that meson can download
  (not used here) and for the new Last Resort font of mpl-data:
  LICENSE_FREETYPE, LICENSE_HARFBUZZ, LICENSE_LAST_RESORT_FONT,
  LICENSE_LIBRAQM, LICENSE_SHEENBIDI.
- LICENSE/LICENSE_CARLOGO is removed: no Carlogo font was shipped.

Fixes:

  pybind11::handle::dec_ref() is being called while the GIL is either
  not held or invalid. [...] The failing pybind11::handle::dec_ref()
  call was triggered on a EnumType object.
  terminate called after throwing an instance of 'std::runtime_error'
    what():  pybind11::handle::dec_ref() PyGILState_Check() failure.
  Aborted

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 DEVELOPERS                                    |   1 +
 .../0001-Convert-to-py-native_enum.patch      | 373 ++++++++++++++++++
 package/python-matplotlib/Config.in           |   4 +
 .../python-matplotlib/python-matplotlib.hash  |   4 +-
 .../python-matplotlib/python-matplotlib.mk    |   6 +-
 5 files changed, 384 insertions(+), 4 deletions(-)
 create mode 100644 package/python-matplotlib/0001-Convert-to-py-native_enum.patch

diff --git a/DEVELOPERS b/DEVELOPERS
index 8f8aec7404..bff9d99808 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -254,6 +254,7 @@ F:	package/monolite/
 F:	package/openjpeg/
 F:	package/p11-kit/
 F:	package/python-can/
+F:	package/python-matplotlib/
 F:	package/python-minimalmodbus/
 F:	package/python-pillow/
 F:	package/python-pydal/
diff --git a/package/python-matplotlib/0001-Convert-to-py-native_enum.patch b/package/python-matplotlib/0001-Convert-to-py-native_enum.patch
new file mode 100644
index 0000000000..79621c775c
--- /dev/null
+++ b/package/python-matplotlib/0001-Convert-to-py-native_enum.patch
@@ -0,0 +1,373 @@
+From 8e5591bcb3163d88bd9900ae74fc043c080aa631 Mon Sep 17 00:00:00 2001
+From: Elliott Sales de Andrade <quantum.analyst@gmail.com>
+Date: Fri, 11 Jul 2025 04:54:34 -0400
+Subject: [PATCH] Convert to py::native_enum
+
+And drop the manual wrapper to emulate it.
+
+Upstream: https://github.com/matplotlib/matplotlib/commit/8e5591bcb3163d88bd9900ae74fc043c080aa631
+Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+---
+ ci/mypy-stubtest-allowlist.txt |   3 +
+ src/_enums.h                   |  95 --------------------
+ src/_image_wrapper.cpp         |   6 +-
+ src/ft2font_wrapper.cpp        | 156 +++++++++++++++------------------
+ 4 files changed, 79 insertions(+), 181 deletions(-)
+ delete mode 100644 src/_enums.h
+
+diff --git a/ci/mypy-stubtest-allowlist.txt b/ci/mypy-stubtest-allowlist.txt
+index b8f054447de0..8252fb25ad39 100644
+--- a/ci/mypy-stubtest-allowlist.txt
++++ b/ci/mypy-stubtest-allowlist.txt
+@@ -29,6 +29,9 @@ matplotlib\.ticker\.LogitLocator\.nonsingular
+ # Stdlib/Enum considered inconsistent (no fault of ours, I don't think)
+ matplotlib\.backend_bases\._Mode\.__new__
+ 
++# pybind11 internals
++matplotlib\..*\.__pybind11_native_enum__
++
+ # 3.6 Pending deprecations
+ matplotlib\.figure\.Figure\.set_constrained_layout
+ matplotlib\.figure\.Figure\.set_constrained_layout_pads
+diff --git a/src/_enums.h b/src/_enums.h
+deleted file mode 100644
+index e607b93f50f2..000000000000
+--- a/src/_enums.h
++++ /dev/null
+@@ -1,95 +0,0 @@
+-#ifndef MPL_ENUMS_H
+-#define MPL_ENUMS_H
+-
+-#include <pybind11/pybind11.h>
+-
+-// Extension for pybind11: Pythonic enums.
+-// This allows creating classes based on ``enum.*`` types.
+-// This code was copied from mplcairo, with some slight tweaks.
+-// The API is:
+-//
+-// - P11X_DECLARE_ENUM(py_name: str, py_base_cls: str, ...: {str, enum value}):
+-//   py_name: The name to expose in the module.
+-//   py_base_cls: The name of the enum base class to use.
+-//   ...: The enum name/value pairs to expose.
+-//
+-//   Use this macro to declare an enum and its values.
+-//
+-// - py11x::bind_enums(m: pybind11::module):
+-//   m: The module to use to register the enum classes.
+-//
+-//   Place this in PYBIND11_MODULE to register the enums declared by P11X_DECLARE_ENUM.
+-
+-// a1 includes the opening brace and a2 the closing brace.
+-// This definition is compatible with older compiler versions compared to
+-// #define P11X_ENUM_TYPE(...) decltype(std::map{std::pair __VA_ARGS__})::mapped_type
+-#define P11X_ENUM_TYPE(a1, a2, ...) decltype(std::pair a1, a2)::second_type
+-
+-#define P11X_CAT2(a, b) a##b
+-#define P11X_CAT(a, b) P11X_CAT2(a, b)
+-
+-namespace p11x {
+-  namespace {
+-    namespace py = pybind11;
+-
+-    // Holder is (py_base_cls, [(name, value), ...]) before module init;
+-    // converted to the Python class object after init.
+-    auto enums = std::unordered_map<std::string, py::object>{};
+-
+-    auto bind_enums(py::module mod) -> void
+-    {
+-      for (auto& [py_name, spec]: enums) {
+-        auto const& [py_base_cls, pairs] =
+-          spec.cast<std::pair<std::string, py::object>>();
+-        mod.attr(py::cast(py_name)) = spec =
+-          py::module::import("enum").attr(py_base_cls.c_str())(
+-            py_name, pairs, py::arg("module") = mod.attr("__name__"));
+-      }
+-    }
+-  }
+-}
+-
+-// Immediately converting the args to a vector outside of the lambda avoids
+-// name collisions.
+-#define P11X_DECLARE_ENUM(py_name, py_base_cls, ...) \
+-  namespace p11x { \
+-    namespace { \
+-      [[maybe_unused]] auto const P11X_CAT(enum_placeholder_, __COUNTER__) = \
+-        [](auto args) { \
+-          py::gil_scoped_acquire gil; \
+-          using int_t = std::underlying_type_t<decltype(args[0].second)>; \
+-          auto pairs = std::vector<std::pair<std::string, int_t>>{}; \
+-          for (auto& [k, v]: args) { \
+-            pairs.emplace_back(k, int_t(v)); \
+-          } \
+-          p11x::enums[py_name] = pybind11::cast(std::pair{py_base_cls, pairs}); \
+-          return 0; \
+-        } (std::vector{std::pair __VA_ARGS__}); \
+-    } \
+-  } \
+-  namespace pybind11::detail { \
+-    template<> struct type_caster<P11X_ENUM_TYPE(__VA_ARGS__)> { \
+-      using type = P11X_ENUM_TYPE(__VA_ARGS__); \
+-      static_assert(std::is_enum_v<type>, "Not an enum"); \
+-      PYBIND11_TYPE_CASTER(type, _(py_name)); \
+-      bool load(handle src, bool) { \
+-        auto cls = p11x::enums.at(py_name); \
+-        PyObject* tmp = nullptr; \
+-        if (pybind11::isinstance(src, cls) \
+-            && (tmp = PyNumber_Index(src.attr("value").ptr()))) { \
+-          auto ival = PyLong_AsLong(tmp); \
+-          value = decltype(value)(ival); \
+-          Py_DECREF(tmp); \
+-          return !(ival == -1 && PyErr_Occurred()); \
+-        } else { \
+-          return false; \
+-        } \
+-      } \
+-      static handle cast(decltype(value) obj, return_value_policy, handle) { \
+-        auto cls = p11x::enums.at(py_name); \
+-        return cls(std::underlying_type_t<type>(obj)).inc_ref(); \
+-      } \
+-    }; \
+-  }
+-
+-#endif /* MPL_ENUMS_H */
+diff --git a/src/_image_wrapper.cpp b/src/_image_wrapper.cpp
+index 6b6dc61dc1c6..4118173b6c0a 100644
+--- a/src/_image_wrapper.cpp
++++ b/src/_image_wrapper.cpp
+@@ -1,4 +1,5 @@
+ #include <pybind11/pybind11.h>
++#include <pybind11/native_enum.h>
+ #include <pybind11/numpy.h>
+ 
+ #include <algorithm>
+@@ -289,7 +290,7 @@ calculate_rms_and_diff(py::array_t<unsigned char> expected_image,
+ 
+ PYBIND11_MODULE(_image, m, py::mod_gil_not_used())
+ {
+-    py::enum_<interpolation_e>(m, "_InterpolationType")
++    py::native_enum<interpolation_e>(m, "_InterpolationType", "enum.Enum")
+         .value("NEAREST", NEAREST)
+         .value("BILINEAR", BILINEAR)
+         .value("BICUBIC", BICUBIC)
+@@ -307,7 +308,8 @@ PYBIND11_MODULE(_image, m, py::mod_gil_not_used())
+         .value("SINC", SINC)
+         .value("LANCZOS", LANCZOS)
+         .value("BLACKMAN", BLACKMAN)
+-        .export_values();
++        .export_values()
++        .finalize();
+ 
+     m.def("resample", &image_resample,
+         "input_array"_a,
+diff --git a/src/ft2font_wrapper.cpp b/src/ft2font_wrapper.cpp
+index e4156480eddd..3b0b48179583 100644
+--- a/src/ft2font_wrapper.cpp
++++ b/src/ft2font_wrapper.cpp
+@@ -1,10 +1,10 @@
+ #define NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION
+ #include <pybind11/pybind11.h>
++#include <pybind11/native_enum.h>
+ #include <pybind11/numpy.h>
+ #include <pybind11/stl.h>
+ 
+ #include "ft2font.h"
+-#include "_enums.h"
+ 
+ #include <set>
+ #include <sstream>
+@@ -26,13 +26,6 @@ const char *Kerning__doc__ = R"""(
+     .. versionadded:: 3.10
+ )""";
+ 
+-P11X_DECLARE_ENUM(
+-    "Kerning", "Enum",
+-    {"DEFAULT", FT_KERNING_DEFAULT},
+-    {"UNFITTED", FT_KERNING_UNFITTED},
+-    {"UNSCALED", FT_KERNING_UNSCALED},
+-);
+-
+ const char *FaceFlags__doc__ = R"""(
+     Flags returned by `FT2Font.face_flags`.
+ 
+@@ -79,29 +72,6 @@ enum class FaceFlags : FT_Long {
+ #undef DECLARE_FLAG
+ };
+ 
+-P11X_DECLARE_ENUM(
+-    "FaceFlags", "Flag",
+-    {"SCALABLE", FaceFlags::SCALABLE},
+-    {"FIXED_SIZES", FaceFlags::FIXED_SIZES},
+-    {"FIXED_WIDTH", FaceFlags::FIXED_WIDTH},
+-    {"SFNT", FaceFlags::SFNT},
+-    {"HORIZONTAL", FaceFlags::HORIZONTAL},
+-    {"VERTICAL", FaceFlags::VERTICAL},
+-    {"KERNING", FaceFlags::KERNING},
+-    {"FAST_GLYPHS", FaceFlags::FAST_GLYPHS},
+-    {"MULTIPLE_MASTERS", FaceFlags::MULTIPLE_MASTERS},
+-    {"GLYPH_NAMES", FaceFlags::GLYPH_NAMES},
+-    {"EXTERNAL_STREAM", FaceFlags::EXTERNAL_STREAM},
+-    {"HINTER", FaceFlags::HINTER},
+-    {"CID_KEYED", FaceFlags::CID_KEYED},
+-    {"TRICKY", FaceFlags::TRICKY},
+-    {"COLOR", FaceFlags::COLOR},
+-    {"VARIATION", FaceFlags::VARIATION},
+-    {"SVG", FaceFlags::SVG},
+-    {"SBIX", FaceFlags::SBIX},
+-    {"SBIX_OVERLAY", FaceFlags::SBIX_OVERLAY},
+-);
+-
+ const char *LoadFlags__doc__ = R"""(
+     Flags for `FT2Font.load_char`, `FT2Font.load_glyph`, and `FT2Font.set_text`.
+ 
+@@ -150,36 +120,6 @@ enum class LoadFlags : FT_Int32 {
+ #undef DECLARE_FLAG
+ };
+ 
+-P11X_DECLARE_ENUM(
+-    "LoadFlags", "Flag",
+-    {"DEFAULT", LoadFlags::DEFAULT},
+-    {"NO_SCALE", LoadFlags::NO_SCALE},
+-    {"NO_HINTING", LoadFlags::NO_HINTING},
+-    {"RENDER", LoadFlags::RENDER},
+-    {"NO_BITMAP", LoadFlags::NO_BITMAP},
+-    {"VERTICAL_LAYOUT", LoadFlags::VERTICAL_LAYOUT},
+-    {"FORCE_AUTOHINT", LoadFlags::FORCE_AUTOHINT},
+-    {"CROP_BITMAP", LoadFlags::CROP_BITMAP},
+-    {"PEDANTIC", LoadFlags::PEDANTIC},
+-    {"IGNORE_GLOBAL_ADVANCE_WIDTH", LoadFlags::IGNORE_GLOBAL_ADVANCE_WIDTH},
+-    {"NO_RECURSE", LoadFlags::NO_RECURSE},
+-    {"IGNORE_TRANSFORM", LoadFlags::IGNORE_TRANSFORM},
+-    {"MONOCHROME", LoadFlags::MONOCHROME},
+-    {"LINEAR_DESIGN", LoadFlags::LINEAR_DESIGN},
+-    {"NO_AUTOHINT", LoadFlags::NO_AUTOHINT},
+-    {"COLOR", LoadFlags::COLOR},
+-    {"COMPUTE_METRICS", LoadFlags::COMPUTE_METRICS},
+-    {"BITMAP_METRICS_ONLY", LoadFlags::BITMAP_METRICS_ONLY},
+-    {"NO_SVG", LoadFlags::NO_SVG},
+-    // These must be unique, but the others can be OR'd together; I don't know if
+-    // there's any way to really enforce that.
+-    {"TARGET_NORMAL", LoadFlags::TARGET_NORMAL},
+-    {"TARGET_LIGHT", LoadFlags::TARGET_LIGHT},
+-    {"TARGET_MONO", LoadFlags::TARGET_MONO},
+-    {"TARGET_LCD", LoadFlags::TARGET_LCD},
+-    {"TARGET_LCD_V", LoadFlags::TARGET_LCD_V},
+-);
+-
+ const char *RenderMode__doc__ = R"""(
+     Render modes.
+ 
+@@ -189,16 +129,6 @@ const char *RenderMode__doc__ = R"""(
+     .. versionadded:: 3.10
+ )""";
+ 
+-P11X_DECLARE_ENUM(
+-    "RenderMode", "Enum",
+-    {"NORMAL", FT_RENDER_MODE_NORMAL},
+-    {"LIGHT", FT_RENDER_MODE_LIGHT},
+-    {"MONO", FT_RENDER_MODE_MONO},
+-    {"LCD", FT_RENDER_MODE_LCD},
+-    {"LCD_V", FT_RENDER_MODE_LCD_V},
+-    {"SDF", FT_RENDER_MODE_SDF},
+-);
+-
+ const char *StyleFlags__doc__ = R"""(
+     Flags returned by `FT2Font.style_flags`.
+ 
+@@ -216,13 +146,6 @@ enum class StyleFlags : FT_Long {
+ #undef DECLARE_FLAG
+ };
+ 
+-P11X_DECLARE_ENUM(
+-    "StyleFlags", "Flag",
+-    {"NORMAL", StyleFlags::NORMAL},
+-    {"ITALIC", StyleFlags::ITALIC},
+-    {"BOLD", StyleFlags::BOLD},
+-);
+-
+ /**********************************************************************
+  * FT2Image
+  * */
+@@ -1481,12 +1404,77 @@ PYBIND11_MODULE(ft2font, m, py::mod_gil_not_used())
+     FT_Library_Version(_ft2Library, &major, &minor, &patch);
+     snprintf(version_string, sizeof(version_string), "%d.%d.%d", major, minor, patch);
+ 
+-    p11x::bind_enums(m);
+-    p11x::enums["Kerning"].attr("__doc__") = Kerning__doc__;
+-    p11x::enums["LoadFlags"].attr("__doc__") = LoadFlags__doc__;
+-    p11x::enums["RenderMode"].attr("__doc__") = RenderMode__doc__;
+-    p11x::enums["FaceFlags"].attr("__doc__") = FaceFlags__doc__;
+-    p11x::enums["StyleFlags"].attr("__doc__") = StyleFlags__doc__;
++    py::native_enum<FT_Kerning_Mode>(m, "Kerning", "enum.Enum", Kerning__doc__)
++        .value("DEFAULT", FT_KERNING_DEFAULT)
++        .value("UNFITTED", FT_KERNING_UNFITTED)
++        .value("UNSCALED", FT_KERNING_UNSCALED)
++        .finalize();
++
++    py::native_enum<LoadFlags>(m, "LoadFlags", "enum.Flag", LoadFlags__doc__)
++        .value("DEFAULT", LoadFlags::DEFAULT)
++        .value("NO_SCALE", LoadFlags::NO_SCALE)
++        .value("NO_HINTING", LoadFlags::NO_HINTING)
++        .value("RENDER", LoadFlags::RENDER)
++        .value("NO_BITMAP", LoadFlags::NO_BITMAP)
++        .value("VERTICAL_LAYOUT", LoadFlags::VERTICAL_LAYOUT)
++        .value("FORCE_AUTOHINT", LoadFlags::FORCE_AUTOHINT)
++        .value("CROP_BITMAP", LoadFlags::CROP_BITMAP)
++        .value("PEDANTIC", LoadFlags::PEDANTIC)
++        .value("IGNORE_GLOBAL_ADVANCE_WIDTH", LoadFlags::IGNORE_GLOBAL_ADVANCE_WIDTH)
++        .value("NO_RECURSE", LoadFlags::NO_RECURSE)
++        .value("IGNORE_TRANSFORM", LoadFlags::IGNORE_TRANSFORM)
++        .value("MONOCHROME", LoadFlags::MONOCHROME)
++        .value("LINEAR_DESIGN", LoadFlags::LINEAR_DESIGN)
++        .value("NO_AUTOHINT", LoadFlags::NO_AUTOHINT)
++        .value("COLOR", LoadFlags::COLOR)
++        .value("COMPUTE_METRICS", LoadFlags::COMPUTE_METRICS)
++        .value("BITMAP_METRICS_ONLY", LoadFlags::BITMAP_METRICS_ONLY)
++        .value("NO_SVG", LoadFlags::NO_SVG)
++        // These must be unique, but the others can be OR'd together; I don't know if
++        // there's any way to really enforce that.
++        .value("TARGET_NORMAL", LoadFlags::TARGET_NORMAL)
++        .value("TARGET_LIGHT", LoadFlags::TARGET_LIGHT)
++        .value("TARGET_MONO", LoadFlags::TARGET_MONO)
++        .value("TARGET_LCD", LoadFlags::TARGET_LCD)
++        .value("TARGET_LCD_V", LoadFlags::TARGET_LCD_V)
++        .finalize();
++
++    py::native_enum<FaceFlags>(m, "FaceFlags", "enum.Flag", FaceFlags__doc__)
++        .value("SCALABLE", FaceFlags::SCALABLE)
++        .value("FIXED_SIZES", FaceFlags::FIXED_SIZES)
++        .value("FIXED_WIDTH", FaceFlags::FIXED_WIDTH)
++        .value("SFNT", FaceFlags::SFNT)
++        .value("HORIZONTAL", FaceFlags::HORIZONTAL)
++        .value("VERTICAL", FaceFlags::VERTICAL)
++        .value("KERNING", FaceFlags::KERNING)
++        .value("FAST_GLYPHS", FaceFlags::FAST_GLYPHS)
++        .value("MULTIPLE_MASTERS", FaceFlags::MULTIPLE_MASTERS)
++        .value("GLYPH_NAMES", FaceFlags::GLYPH_NAMES)
++        .value("EXTERNAL_STREAM", FaceFlags::EXTERNAL_STREAM)
++        .value("HINTER", FaceFlags::HINTER)
++        .value("CID_KEYED", FaceFlags::CID_KEYED)
++        .value("TRICKY", FaceFlags::TRICKY)
++        .value("COLOR", FaceFlags::COLOR)
++        .value("VARIATION", FaceFlags::VARIATION)
++        .value("SVG", FaceFlags::SVG)
++        .value("SBIX", FaceFlags::SBIX)
++        .value("SBIX_OVERLAY", FaceFlags::SBIX_OVERLAY)
++        .finalize();
++
++    py::native_enum<FT_Render_Mode>(m, "RenderMode", "enum.Enum", RenderMode__doc__)
++        .value("NORMAL", FT_RENDER_MODE_NORMAL)
++        .value("LIGHT", FT_RENDER_MODE_LIGHT)
++        .value("MONO", FT_RENDER_MODE_MONO)
++        .value("LCD", FT_RENDER_MODE_LCD)
++        .value("LCD_V", FT_RENDER_MODE_LCD_V)
++        .value("SDF", FT_RENDER_MODE_SDF)
++        .finalize();
++
++    py::native_enum<StyleFlags>(m, "StyleFlags", "enum.Flag", StyleFlags__doc__)
++        .value("NORMAL", StyleFlags::NORMAL)
++        .value("ITALIC", StyleFlags::ITALIC)
++        .value("BOLD", StyleFlags::BOLD)
++        .finalize();
+ 
+     py::class_<FT2Image>(m, "FT2Image", py::is_final(), py::buffer_protocol(),
+                          PyFT2Image__doc__)
diff --git a/package/python-matplotlib/Config.in b/package/python-matplotlib/Config.in
index 13894004aa..8aead0660b 100644
--- a/package/python-matplotlib/Config.in
+++ b/package/python-matplotlib/Config.in
@@ -2,11 +2,13 @@ config BR2_PACKAGE_PYTHON_MATPLOTLIB
 	bool "python-matplotlib"
 	depends on BR2_INSTALL_LIBSTDCPP
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
+	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # libraqm -> harfbuzz
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
 	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
 	depends on BR2_HOST_GCC_AT_LEAST_9 # host-python-numpy
 	select BR2_PACKAGE_FREETYPE # runtime
 	select BR2_PACKAGE_LIBPNG # runtime
+	select BR2_PACKAGE_LIBRAQM # runtime
 	select BR2_PACKAGE_PYTHON_CERTIFI # runtime
 	select BR2_PACKAGE_PYTHON_CONTOURPY # runtime
 	select BR2_PACKAGE_PYTHON_CYCLER
@@ -39,10 +41,12 @@ config BR2_PACKAGE_PYTHON_MATPLOTLIB_QT
 	select BR2_PACKAGE_PYTHON_PYQT5
 	select BR2_PACKAGE_QT5BASE_FONTCONFIG
 	select BR2_PACKAGE_QT5BASE_WIDGETS
+	select BR2_PACKAGE_QT5SVG
 
 endif
 
 comment "python-matplotlib needs a glibc or musl toolchain w/ C++, gcc >= 9, host gcc >= 9"
+	depends on BR2_TOOLCHAIN_HAS_SYNC_4
 	depends on !(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL) || \
 		!BR2_INSTALL_LIBSTDCPP || !BR2_HOST_GCC_AT_LEAST_9 || \
 		!BR2_TOOLCHAIN_GCC_AT_LEAST_9
diff --git a/package/python-matplotlib/python-matplotlib.hash b/package/python-matplotlib/python-matplotlib.hash
index aadddc7d99..5158090a71 100644
--- a/package/python-matplotlib/python-matplotlib.hash
+++ b/package/python-matplotlib/python-matplotlib.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/matplotlib/json
-md5  6bec2e78642cbd44c012718835ab024e  matplotlib-3.10.9.tar.gz
-sha256  fd66508e8c6877d98e586654b608a0456db8d7e8a546eb1e2600efd957302358  matplotlib-3.10.9.tar.gz
+md5  4ad8ab80a31da553e4a81679be71f089  matplotlib-3.11.2.tar.gz
+sha256  cec596316640f2b394b8f0daa0ea61a8eae82d017b620b9f202befb972a59ea4  matplotlib-3.11.2.tar.gz
 # Locally computed sha256 checksums
 sha256  5a1a81ea301728c8bba2933da832c0cd62229daf20893a024ab3d53244468dbc  LICENSE/LICENSE
diff --git a/package/python-matplotlib/python-matplotlib.mk b/package/python-matplotlib/python-matplotlib.mk
index 067bd68685..a1ab490271 100644
--- a/package/python-matplotlib/python-matplotlib.mk
+++ b/package/python-matplotlib/python-matplotlib.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_MATPLOTLIB_VERSION = 3.10.9
+PYTHON_MATPLOTLIB_VERSION = 3.11.2
 PYTHON_MATPLOTLIB_SOURCE = matplotlib-$(PYTHON_MATPLOTLIB_VERSION).tar.gz
-PYTHON_MATPLOTLIB_SITE = https://files.pythonhosted.org/packages/63/1b/4be5be87d43d327a0cf4de1a56e86f7f84c89312452406cf122efe2839e6
+PYTHON_MATPLOTLIB_SITE = https://files.pythonhosted.org/packages/e7/c8/9aa712a0afb882649424dd8de8ad9aa6235e796e84c6052e8f6dc1598d0d
 PYTHON_MATPLOTLIB_LICENSE = Python-2.0
 PYTHON_MATPLOTLIB_LICENSE_FILES = LICENSE/LICENSE
 PYTHON_MATPLOTLIB_DEPENDENCIES = \
@@ -16,12 +16,14 @@ PYTHON_MATPLOTLIB_DEPENDENCIES = \
 	host-python-numpy \
 	host-python-setuptools-scm \
 	libpng \
+	libraqm \
 	python-cycler \
 	python-pybind \
 	qhull
 PYTHON_MATPLOTLIB_CONF_OPTS = \
 	-Dmacosx=false \
 	-Dsystem-freetype=true \
+	-Dsystem-libraqm=true \
 	-Dsystem-qhull=true
 PYTHON_MATPLOTLIB_CONF_ENV += \
 	_PYTHON_SYSCONFIGDATA_NAME=$(PKG_PYTHON_SYSCONFIGDATA_NAME) \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

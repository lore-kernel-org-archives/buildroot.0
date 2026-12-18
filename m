Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B24606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 09:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NwBeaF3x
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7EBF340FC4;
	Fri, 18 Dec 2026 09:45:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MSHTr_552eBp; Fri, 18 Dec 2026 09:45:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2BC7840D4C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587147;
	b=iwwaRQ3qhBNIMptbyWqvvtgSyoObyGNcp/qHWHR03MCTF/vN+yFO/v1ACQn+jHQ0Mjsz
	 i4iqYbkYUPzR3SsTW4hFYK30WosL6IWMyWfuHvFlsUoJci47rg8BogTnnUK6sZMmTMQlG
	 AG+0wZUffdPAx+0XLdJ9f15c2EEFdhYmJAm4wdk+fifTzdOdktzXAG/ju0SPcIFMn9/t5
	 taC9pHnVC369am1U1ztpoUACMiu4WDb9MBMMOebvHHOA0XlNI1v/VYBdbJBNPmLRd2DW1
	 Qt0ane5t0f6i9TIOk+dgfQpUVxG5Ktc8lfYLX7ZZgGFWY4FW/9ihDx9j5IDdaMJtycg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=GvMIWawEiGx6XO2+zGuB5OyDdMzF9ChiYJe9BSK2nOU=;
	b=MBfhYwRp/Zbm7uNb7yIlqEvDrfAjePQwJoYit1KlpfOIs3O4NE1SeqXly1STmTNWFlaq
	 CJkC7jMXoJGgOjRR9aRupPPtRTg6iJ+qTJRcjmuv42jlKGgjNMntdl4Uv8o7p2AzkXGT6
	 kDPhLHGy8kmJjVkQIdiAjsGMRkbIQ2T9q3KnXGI3w54S6yQpGlg3CNLKwn3hK+44NyfU6
	 vCCud9EzTdAojTbXkWvHxc5fFKkB1s1rDY7JmE45ZJTpzxvKWi3Q4xEN04biGeZVAHT9P
	 QJ1pBZiXVBT39IJT/IW0vtOKXGrA43R1bhRz/4QIu4ynNzPihSuIMek0iUuCydacgzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797587147;
	bh=GvMIWawEiGx6XO2+zGuB5OyDdMzF9ChiYJe9BSK2nOU=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=NwBeaF3xr42E84pVJnxxH7hv6IQ46QCZFSKgCdCpGudU7vDfWVjLBeJVK//TPR287
	 gUsJUimP4txmWoo3SuH9Ywi1LKfTPbmHpDW3V02Ia2gKkFVPMLvOJFEUkQqWDl1Wxt
	 W/luI950xS1KlLPVblBcNBiENcccrnWM1H0hOstFNcaJKyRplnoK9rGf0kTzY4KSTP
	 rjTXltB2lbzKCqwAdPAqDMiW45/I6Uq4abSnevJfEovM57IbKbBkctMJ1hY+Gd4icw
	 YmEpPw2mPU8g6IK42/1E7gG8on5UUu4h3mQ2pHMnDnKMtZkNQTxBON+POTGNbg3hCQ
	 3sKvl1jt43coA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2BC7840D4C;
	Fri, 18 Dec 2026 09:45:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7CA4F169
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 09:45:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6E58C606E9
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 09:45:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bw5ctczfAJ2a for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 09:45:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F06BC606B3
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F06BC606B3
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 09:45:43 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c598afac7ebso1730966b.1
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 01:45:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587141; x=1798191941;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g2lK/nfIAszz5DgT+tlV5cKqQtmNxlTQYbWIq2lfA/o=;
 b=iz3xVs8LPUNCpAViIvU8dF9jHMSDz0gdfzYU2QzLE2lCRItN7DWM6aV/6yXlWweJ6M
 8eecRBA3a7iEaeitUrqRY4UwDtBkMHYiPJx25w7kB2LLR0wN/nRcLdV9vIKf1XaizA/q
 8vjNYrFfQQvBgOuKSsHtoaRFyMSrDckonsr3RSPNXVfyD7Lr8hJVTpIVHShcxfddeZg6
 kCdzc3t/w0ty4jMj6QAVYPr2rpjDk8Uny61nddgVxg2gGUnGoA4agWRwRBPvj1i22nA6
 bMfb8qK46NWkbyBZ9YFC+vqmZVWnACcL/rQsU25l3yTxxIPlQ/AI38buNSWBaZqG3RCl
 Fsig==
X-Gm-Message-State: AB4q+uGZy4Tzfc58jER3UW/peh2ez419998JR9IddT1mkKpiTn6HGJ7E
 UhgFzURmvZTkD+g+lZ7J5DfJz4pgRovNgF+AHvArI6t9tOcfbFJEm7fHKasJWg==
X-Gm-Gg: AZFdTZew8vMJwVYU5u2KecG/6osiuZnq0XYHCWlm+DA+BgT/Fuix3fKyj19LWm/fD+o
 ST/YBaPtU2HzWnIogPJ8cYfynsbs/5YDKubG4qSEDtWeKXlcgagjs0U5kxnfXCz/POK0VB9glt0
 F+pLtCUNr7C79Ipr9jCwQcOs0JZaGsX2cYH+uLmwObWcYzy+sSMyvddxJVDgwAG5tp1HKm/9y3f
 AFTyA+7Gl2bdk/cA0YXawgkBJkbe869Jo6WC6jQjzC3Zr1WvNP+oVwItL+6o/PQc83+Ya/GshSR
 AtIiJ4ywNEY7Kh/sfyysQtb7q1SiUNB+768gWYaTcXSPifBfxTlrl1q4/ikWYyyE0j9F1sXbInU
 ZzYuFeDLdZkKJkyCtKM0nUBnRVElnpFEAtBHAXYHnSaxL63gicIaPhx8zrhw8+qP5+rh0DGKXIl
 ShnZi0cAPaSxmH6h1IRu/umn0inFNffD5K6Pz9CE2qM5CCy59cH8sXZ4BMVA46pQXBFCFv/M/Yn
 +yFoTZz+syyHU8cL7egaeBp9r+8VJnX6qBSMNUsF77CrRDBKCYRQeBsPKmMeudps6hyZi3nATma
 4OifonXKqs98fu1aGT6Vp4au3cfRT6UAMl52adwVWoMjkN4HO0o4eLTObfZhRT8Zt3CQbuJdF7B
 1tK5tIUm81QqZeHR4NUt013KIQgoAW9FG8CxmHgyFouNlQN99kXU=
X-Received: by 2002:a17:907:9612:b0:c55:6402:4565 with SMTP id
 a640c23a62f3a-c56a3781e82mr332509366b.42.1797587141307; 
 Fri, 18 Dec 2026 01:45:41 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56c6e710desm31508766b.81.2026.12.18.01.45.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:45:40 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 10:45:40 +0100
Message-Id: <20261218094540.2220024-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pymupdf: fix build with SWIG 4.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The classic implementation of PyMuPDF, which is the one we build, uses
Python 2 C API functions in its SWIG interface files, which only
worked thanks to compatibility macros in the SWIG generated code. SWIG
4.5.0 removed them, so the build fails:

  fitz_old.i.c:7315:16: error: implicit declaration of function 'PyString_FromString'; did you mean 'PyLong_FromString'? [-Wimplicit-function-declaration]
  fitz_old.i.c:7601:28: error: implicit declaration of function 'PyInt_AsLong'; did you mean 'PyLong_AsLong'? [-Wimplicit-function-declaration]
  fitz_old.i.c:9531:30: error: implicit declaration of function 'PyString_AsString' [-Wimplicit-function-declaration]

In addition, since SWIG 4.4.0 the %init code ends up in the int
returning exec function of the multi-phase module initialization,
where "return NULL" fails:

  fitz_old.i.c:36486:12: error: returning 'void *' from a function with return type 'int' makes integer from pointer without a cast [-Wint-conversion]

Add a patch that uses the Python 3 functions these macros mapped to,
and returns -1 from the %init code with SWIG >= 4.4.0. It is not
upstreamable, as the classic implementation is no longer part of
upstream releases since 1.24.2.

This issue has been present since commit f8a1acdb6c30 ("package/swig:
bump version to 4.5.1"), which updated SWIG from 4.1.1. It therefore
affects 2026.11 and later.

Fixes:
https://autobuild.buildroot.org/results/912d36a26374de494646c86caa3f3cf54f473d7b

Fixes: f8a1acdb6c300b32c4b29a9b41e9cafbd1389962 ("package/swig: bump version to 4.5.1")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...rc_classic-fix-build-with-SWIG-4.5.0.patch | 151 ++++++++++++++++++
 1 file changed, 151 insertions(+)
 create mode 100644 package/python-pymupdf/0002-src_classic-fix-build-with-SWIG-4.5.0.patch

diff --git a/package/python-pymupdf/0002-src_classic-fix-build-with-SWIG-4.5.0.patch b/package/python-pymupdf/0002-src_classic-fix-build-with-SWIG-4.5.0.patch
new file mode 100644
index 0000000000..4c2297676d
--- /dev/null
+++ b/package/python-pymupdf/0002-src_classic-fix-build-with-SWIG-4.5.0.patch
@@ -0,0 +1,151 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Fri, 18 Dec 2026 10:28:49 +0100
+Subject: [PATCH] src_classic: fix build with SWIG >= 4.5.0
+
+SWIG 4.5.0 removed the Python 2 compatibility macros from the generated
+code, so the build fails:
+
+  fitz_old.i.c:7315:16: error: implicit declaration of function 'PyString_FromString'; did you mean 'PyLong_FromString'? [-Wimplicit-function-declaration]
+  fitz_old.i.c:7601:28: error: implicit declaration of function 'PyInt_AsLong'; did you mean 'PyLong_AsLong'? [-Wimplicit-function-declaration]
+  fitz_old.i.c:9531:30: error: implicit declaration of function 'PyString_AsString' [-Wimplicit-function-declaration]
+
+Use the Python 3 functions these macros mapped to instead.
+
+Also, since SWIG 4.4.0, the %init code is placed in the module exec
+function of the multi-phase initialization, which returns an int, so
+returning NULL on error fails:
+
+  fitz_old.i.c:36486:12: error: returning 'void *' from a function with return type 'int' makes integer from pointer without a cast [-Wint-conversion]
+
+Return -1 there with SWIG >= 4.4.0.
+
+Upstream: N/A, the classic implementation is no longer part of releases since 1.24.2
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ src_classic/fitz_old.i       |  8 +++++++-
+ src_classic/helper-fields.i  | 14 +++++++-------
+ src_classic/helper-select.i  |  2 +-
+ src_classic/helper-xobject.i |  2 +-
+ 4 files changed, 16 insertions(+), 10 deletions(-)
+
+diff --git a/src_classic/fitz_old.i b/src_classic/fitz_old.i
+index 34f46f0..e0d49b0 100644
+--- a/src_classic/fitz_old.i
++++ b/src_classic/fitz_old.i
+@@ -203,7 +203,13 @@ static PyObject *JM_Exc_CurrentException;
+     if(!gctx)
+     {
+         PyErr_SetString(PyExc_RuntimeError, "Fatal error: cannot create global context.");
++        /* Since SWIG 4.4.0, %init code is part of the int-returning
++        Py_mod_exec slot function (multi-phase initialization). */
++        #if SWIG_VERSION >= 0x040400
++        return -1;
++        #else
+         return NULL;
++        #endif
+     }
+     fz_register_document_handlers(gctx);
+ 
+@@ -6790,7 +6796,7 @@ def get_oc_items(self) -> list:
+             fz_try(gctx) {
+                 pdf_page *page = pdf_page_from_fz_page(gctx, (fz_page *) $self);
+                 if (!page) goto finished;  // have no PDF
+-                int xref = (int) PyInt_AsLong(PyDict_GetItem(linkdict, dictkey_xref));
++                int xref = (int) PyLong_AsLong(PyDict_GetItem(linkdict, dictkey_xref));
+                 if (xref < 1) goto finished;  // invalid xref
+                 pdf_obj *annots = pdf_dict_get(gctx, page->obj, PDF_NAME(Annots));
+                 if (!annots) goto finished;  // have no annotations
+diff --git a/src_classic/helper-fields.i b/src_classic/helper-fields.i
+index 721dc34..e173acc 100644
+--- a/src_classic/helper-fields.i
++++ b/src_classic/helper-fields.i
+@@ -323,7 +323,7 @@ PyObject *JM_listbox_value(fz_context *ctx, pdf_annot *annot)
+     pdf_obj *annot_obj = pdf_annot_obj(ctx, annot);
+     pdf_obj *optarr = pdf_dict_get(ctx, annot_obj, PDF_NAME(V));
+     if (pdf_is_string(ctx, optarr))         // a single string
+-        return PyString_FromString(pdf_to_text_string(ctx, optarr));
++        return PyUnicode_FromString(pdf_to_text_string(ctx, optarr));
+ 
+     // value is an array (may have len 0)
+     n = pdf_array_len(ctx, optarr);
+@@ -609,7 +609,7 @@ void JM_set_widget_properties(fz_context *ctx, pdf_annot *annot, PyObject *Widge
+     Py_ssize_t i, n = 0;
+     int d;
+     PyObject *value = GETATTR("field_type");
+-    int field_type = (int) PyInt_AsLong(value);
++    int field_type = (int) PyLong_AsLong(value);
+     Py_DECREF(value);
+ 
+     // rectangle --------------------------------------------------------------
+@@ -642,7 +642,7 @@ void JM_set_widget_properties(fz_context *ctx, pdf_annot *annot, PyObject *Widge
+         dashes = pdf_new_array(ctx, pdf, n);
+         for (i = 0; i < n; i++) {
+             pdf_array_push_int(ctx, dashes,
+-                               (int64_t) PyInt_AsLong(PySequence_ITEM(value, i)));
++                               (int64_t) PyLong_AsLong(PySequence_ITEM(value, i)));
+         }
+         pdf_dict_putl_drop(ctx, annot_obj, dashes,
+                                 PDF_NAME(BS),
+@@ -670,7 +670,7 @@ void JM_set_widget_properties(fz_context *ctx, pdf_annot *annot, PyObject *Widge
+ 
+     // entry ignored - may be used later
+     /*
+-    int text_format = (int) PyInt_AsLong(GETATTR("text_format"));
++    int text_format = (int) PyLong_AsLong(GETATTR("text_format"));
+     */
+ 
+     // field label -----------------------------------------------------------
+@@ -701,14 +701,14 @@ void JM_set_widget_properties(fz_context *ctx, pdf_annot *annot, PyObject *Widge
+     if (field_type == PDF_WIDGET_TYPE_TEXT)
+     {
+         value = GETATTR("text_maxlen");
+-        int text_maxlen = (int) PyInt_AsLong(value);
++        int text_maxlen = (int) PyLong_AsLong(value);
+         if (text_maxlen) {
+             pdf_dict_put_int(ctx, annot_obj, PDF_NAME(MaxLen), text_maxlen);
+         }
+         Py_XDECREF(value);
+     }
+     value = GETATTR("field_display");
+-    d = (int) PyInt_AsLong(value);
++    d = (int) PyLong_AsLong(value);
+     Py_XDECREF(value);
+     pdf_field_set_display(ctx, annot_obj, d);
+ 
+@@ -748,7 +748,7 @@ void JM_set_widget_properties(fz_context *ctx, pdf_annot *annot, PyObject *Widge
+ 
+     // field flags ------------------------------------------------------------
+     value = GETATTR("field_flags");
+-    int field_flags = (int) PyInt_AsLong(value);
++    int field_flags = (int) PyLong_AsLong(value);
+     Py_XDECREF(value);
+     if (!PyErr_Occurred()) {
+         if (field_type == PDF_WIDGET_TYPE_COMBOBOX) {
+diff --git a/src_classic/helper-select.i b/src_classic/helper-select.i
+index 33400df..9fe52f0 100644
+--- a/src_classic/helper-select.i
++++ b/src_classic/helper-select.i
+@@ -232,7 +232,7 @@ void retainpages(fz_context *ctx, globals *glo, PyObject *liste)
+     Py_ssize_t page;
+     fz_try(ctx) {
+         for (page = 0; page < argc; page++) {
+-            i = (int) PyInt_AsLong(PySequence_ITEM(liste, page));
++            i = (int) PyLong_AsLong(PySequence_ITEM(liste, page));
+             if (i < 0 || i >= pagecount) {
+                 RAISEPY(ctx, MSG_BAD_PAGENO, PyExc_ValueError);
+             }
+diff --git a/src_classic/helper-xobject.i b/src_classic/helper-xobject.i
+index 7f9c9c9..be09f3d 100644
+--- a/src_classic/helper-xobject.i
++++ b/src_classic/helper-xobject.i
+@@ -137,7 +137,7 @@ static void show(const char* prefix, PyObject* obj)
+     }
+     PyObject* obj_repr = PyObject_Repr( obj);
+     PyObject* obj_repr_u = PyUnicode_AsEncodedString( obj_repr, "utf-8", "~E~");
+-    const char* obj_repr_s = PyString_AsString( obj_repr_u);
++    const char* obj_repr_s = PyBytes_AsString( obj_repr_u);
+     printf( "%s%s\n", prefix, obj_repr_s);
+     fflush(stdout);
+ }
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

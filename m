Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8E7606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mi4RKaUa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D99BC80B22;
	Tue, 29 Dec 2026 10:20:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EkJqTgeVc9mj; Tue, 29 Dec 2026 10:20:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E388080B36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798539629;
	b=a/C8c6/RPcAIMfOhFYgSUslt8eWnoqgZxdLhWr8HdWlLi7xyMg4rSrtt2UJvkgTPdX26
	 EsrosfM50dalarBtq3H5zJjvSiuMczBqnSJC7yXz9wKrsFtrB/LjD8UBZCfOu4p66Tx+U
	 DOEZAp4GFsvlgiA75IRxUBnT6trOWHJtFHT0K4V9jl+fwUHtkG+HsLwhKX5SU9bVKYHLA
	 dSJddzVSWdZP4fMyOlnJJiSPCbuvtlX25YaMgZeFaQE+0IZyRXBHP0z0y23533hNot6kD
	 t8q246KurPOk29kSpnOxv7On6pl5U3U7CSmFB6z8nSKLT2z6G6tNjPyuSqMyto6lxNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798539629;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kgPt7wEdw9SQ+4CdOO6xVa/YOgCtHHhA7wxcvXA6iAk=;
	b=sNF3sE7xf7NzErSh58rQIMSE1HMyesUHEXe7MCrIrGQZjD6hI+/5xQsqTdJskggKt1yi
	 fTAHKBlY9UCXeO+ju2/gFy4TR0BB3+a0qZGrnXV2Yv0LHtkAaYt53JfxKiLUwPosm3a1D
	 cVnf196BRBRbk3CFhQAAI030Y7t88LKVgho18u0zSQAuBaYjNvrJqL7h6FTxZoWuhpiG0
	 v6R5haNiLiavMNRD+2EPBeSIfA6k+OyAybPfCpsZ9g+EUrBYH4+Oeoisby/1NuRg73XmJ
	 6nj8+D4uukQ1tUMDcAoueMXKBRS0+aiFs7/4mexBH7BbGRQ4KBx+hCpg7QzYeuDOIGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798539629;
	bh=kgPt7wEdw9SQ+4CdOO6xVa/YOgCtHHhA7wxcvXA6iAk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mi4RKaUaRgeLMxMyGl60Vt8cI7PkOQckBGaLgmbkDFn25anFb/eriTR8lTZdffQpV
	 IXKnmOhJpoQIiicFfRDUevmsHD/bnfL5ZYD7GU6zUC+0UbDjeEwzmui5a6ntE8Ijt0
	 uyxoduN9BtdMcDo9GQMPNQr9la50mJBTO8R492H+s+A8/tbRpO1+jDnG0QqFDC76PH
	 W8mj+nI3cwNN7mblerbExWDQdq9Ap7MYkfMWQ31kUG1QFzjFeH8agqoO8QjddIDX1H
	 IKKjG3mm9yDWqGxnbaiarXU9HER7Vcrc4mdzdw8Rl/o1lVDuR5DcGXvhCIT2+/bqpP
	 qwZiR2rVqY2lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E388080B36;
	Tue, 29 Dec 2026 10:20:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 34F321A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:20:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 26D0980B36
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:20:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rg6oYPm7stUb for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:20:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AF6EA80B22
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AF6EA80B22
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:20:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 502521A1C92;
 Tue, 29 Dec 2026 10:20:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1E23D60772;
 Tue, 29 Dec 2026 10:20:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 49E931155006C; Tue, 29 Dec 2026 11:20:21 +0100 (CET)
Date: Tue, 29 Dec 2026 11:20:19 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>
Message-ID: <azOCFem8RBsA80Sa@windsurf>
References: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-3-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210151112.2421995-3-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v7 2/5] package/python-pyside6: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Thu, Dec 10, 2026 at 04:11:09PM +0100, Angelo Compagnucci wrote:

> diff --git a/package/qt6/Config.in b/package/qt6/Config.in
> index ee8863cf1f..25a3b3f234 100644
> --- a/package/qt6/Config.in
> +++ b/package/qt6/Config.in
> @@ -44,6 +44,7 @@ menuconfig BR2_PACKAGE_QT6
>  
>  if BR2_PACKAGE_QT6
>  
> +source "package/qt6/python-pyside6/Config.in"
>  source "package/qt6/python-shiboken6/Config.in"
>  source "package/qt6/qt6base/Config.in"
>  source "package/qt6/qt6charts/Config.in"
> diff --git a/package/qt6/python-pyside6/Config.in b/package/qt6/python-pyside6/Config.in
> new file mode 100644
> index 0000000000..1b1a2ecc04
> --- /dev/null
> +++ b/package/qt6/python-pyside6/Config.in
> @@ -0,0 +1,32 @@
> +config BR2_PACKAGE_PYTHON_PYSIDE6
> +	bool "python-pyside6"
> +	depends on BR2_PACKAGE_PYTHON3
> +	depends on BR2_PACKAGE_QT6

This depends on is not needed (same reason as previous patch).

> +	depends on BR2_PACKAGE_QT6_GL_SUPPORTS # QtGui OpenGL classes

So building PySide6 does require GUI support with OpenGL? You can't
like have only the bindings for QtCore/QtNetwork and do non-GUI Qt
applications in Python?

> diff --git a/package/qt6/python-pyside6/python-pyside6.mk b/package/qt6/python-pyside6/python-pyside6.mk
> new file mode 100644
> index 0000000000..05120940d3
> --- /dev/null
> +++ b/package/qt6/python-pyside6/python-pyside6.mk
> @@ -0,0 +1,86 @@
> +################################################################################
> +#
> +# python-pyside6
> +#
> +################################################################################
> +
> +# Qt for Python must have the same version as Qt6
> +PYTHON_PYSIDE6_VERSION = $(QT6_VERSION)
> +PYTHON_PYSIDE6_SITE = https://download.qt.io/official_releases/QtForPython/pyside6/PySide6-$(PYTHON_PYSIDE6_VERSION)-src
> +PYTHON_PYSIDE6_SOURCE = pyside-setup-everywhere-src-$(PYTHON_PYSIDE6_VERSION).tar.xz

So it's really the same tarball as the python-shiboken6, then what is
the reason for having a separate package?

Is it because it's easier to re-use the CMake machinery with one
package using PYTHON_SHIBOKEN6_SUBDIR = sources/shiboken6 and the one
other using PYTHON_PYSIDE6_SUBDIR = sources/pyside6 or are there other
reasons?

> +PYTHON_PYSIDE6_CPE_ID_VENDOR = qt
> +PYTHON_PYSIDE6_CPE_ID_PRODUCT = pyside

Do you have any evidence that these are the correct CPE identifiers?

> +# The modules are built in the order of this list, and a module needs
> +# the ones before it. Keep the order of ALL_ESSENTIAL_MODULES and
> +# ALL_OPTIONAL_MODULES in sources/pyside6/cmake/PySideHelpers.cmake.

This is not very clear. Do you mean that the value passed to the
-DMODULES option *must* be in the same order as ALL_ESSENTIAL_MODULES
and ALL_OPTIONAL_MODULES?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143D4606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YOu6/h5X
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5FA780ADA;
	Tue, 29 Dec 2026 09:49:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DnXhc_TqGaaJ; Tue, 29 Dec 2026 09:49:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 12F8680AE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798537749;
	b=QObb6DEl2Rpm+yjNUjDzNlwDUMcRO9uE7VsH2SSBpCRh15Aly9ekLLsu5g8Qlu46S0LU
	 iUydamVatv62FLqXlEaxB8qu44cQjxHtRdjOk10bljkHzxOcyhPp/mTj4ZrqZA68bxvHS
	 hdSmiEvBrL/uAydWlLzSI/0jUqv5GonpMw5JcrulXplMCYOJ7L9b/ctM3Iv2UyIVdIBW7
	 D43DyJhbi6QDXVB+2wAH/5Q/ENMvvFQQ0E9aaWZvl4ZmbwrZIOqh4/duaSK4f3+bukyys
	 iWZEv+kZHsF8rV+9whmr4M2CbbekdHinvVt1lu/W35e7FhF2bhG9Czboub8y08pJOVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798537749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MglPnv1qAUnmQc+8pgZRGI4WVEVU3J8bbhm6U7l05iw=;
	b=V8Jc6SMSQnKH6JVbbiwdP901M/lWNv87la6GFiCc+iOrS0KAlaM+VT6TXDm8yKIKDVx/
	 oBY9mo4Cm2F8TAxZKp6xCRcPdCyvsRkxMk0l+gUrUU28fF+aaXipZUyRy4EybYsVxJVFS
	 dIstio3XYHeSZ3XxnAmk9afKu4JhSfzrAMznp0jAFuiz0PX5C8UPS828crmpCQPW8uq4n
	 UHLjKwgMz2lDuGXZmV8U10+uOdgozDw8rotBMydnG/xbaw2MOUngwr8WoIRZ5voQ1QXFd
	 DpudKe78hNZLjRXH11HMKLny66iqeN/U06teWPPhUVyhiie0/cn0E4fnAwjnO3lf0mg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798537749;
	bh=MglPnv1qAUnmQc+8pgZRGI4WVEVU3J8bbhm6U7l05iw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YOu6/h5XqN9jffS27mOP1FxWc3v527d5LzYwTU3F4bJq7a59bjvbH9K3XPIGUbod+
	 JSHFHT4NCU3+ONrqYfqVgKdHhmDlMd4PgsEKnhyB5D40nItYsIDqMkI/mzjpVw/RRN
	 YjNH1pDApZn0n4SdRoV1yMXzg2TJaGfI5ik48y+oHAU48bAiACJ0R3sjpSnsjSZ4A7
	 p4sXnpJPAMtcoiff0iCg2iTpGDqzMcm9560BkshxengRK7cVsF7kR33/GcvPVDczCp
	 F7w6JrdKf2hbXRlRd8U5L8izuMASXf66qMgd7CjEYodzR1+63yY8PTsdV9+7jE+RaE
	 M7yNo1O7OgkbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12F8680AE7;
	Tue, 29 Dec 2026 09:49:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 789DE1A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:49:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6A6CF80AE7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EuWG1ddKE-gv for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:49:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 73F6D80ADA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 73F6D80ADA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:49:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 4AB42C17B7A;
 Tue, 29 Dec 2026 09:49:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E8BC360772;
 Tue, 29 Dec 2026 09:49:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6BFFE11550051; Tue, 29 Dec 2026 10:49:03 +0100 (CET)
Date: Tue, 29 Dec 2026 10:49:02 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>
Message-ID: <azOBPeOL-cHlSzCA@windsurf>
References: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210151112.2421995-2-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v7 1/5] package/python-shiboken6: new package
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

On Thu, Dec 10, 2026 at 04:11:08PM +0100, Angelo Compagnucci wrote:
> From: Dylan Bespalko <dylan.bespalko@gmail.com>
> 
> There are actually three projects combined in the PySide6 repo:
>   - Shiboken6 (package/python-shiboken6): A C++/Python Binding Generator
>   - PySide6 (package/python-pyside6): A C++/Python binding of Qt6

Even with this explanation, I'm still not clear on what is the
difference between the target part of Shiboken6 and PySide6.

I understand that Shiboken6 provides a C++/Python Binding Generator
that runs on the host, but what is the target side of Shiboken6?

> - The host package builds the binding generator. The generator uses
>   libclang, from host-clang, to read the C++ headers of the target.
> - The target package builds the shiboken6 library and its Python
>   module. The generated bindings need them at run time.

So the target part of Shiboken6 is not related to Qt per-se (i.e it's
not the Qt Python bindings), but it's some Python code that any Python
binding generated by Shiboken6 will need?

> diff --git a/package/qt6/python-shiboken6/Config.in b/package/qt6/python-shiboken6/Config.in
> new file mode 100644
> index 0000000000..6ded490baf
> --- /dev/null
> +++ b/package/qt6/python-shiboken6/Config.in
> @@ -0,0 +1,12 @@
> +config BR2_PACKAGE_PYTHON_SHIBOKEN6
> +	bool "python-shiboken6"
> +	depends on BR2_PACKAGE_PYTHON3
> +	depends on BR2_PACKAGE_QT6

This depends on is not needed as this Config.in file is already
included inside an if BR2_PACKAGE_QT6...endif condition. Please do not
resend just for this, it can be fixed when applying.

> +PYTHON_SHIBOKEN6_CPE_ID_VENDOR = qt
> +PYTHON_SHIBOKEN6_CPE_ID_PRODUCT = shiboken

How do you know these CPE identifiers are valid?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

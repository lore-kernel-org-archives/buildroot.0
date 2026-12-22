Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98049606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jyYg9/8M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UuEoMaXd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76B25806A4;
	Tue, 22 Dec 2026 18:38:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uf2VMUanUTDm; Tue, 22 Dec 2026 18:38:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8EF4280E76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964708;
	b=IXQrI0+ZW39Ko8czBqfVJMgMCFJg4g4Ft2ZfgXigQigkmN9+eN6f2FaQtNPRP6ffF6O4
	 nIDaXz5pQGkwG9KT15IUV1EPMHBXWeXswImmQH8bkeTBSU/4CBKOQjhtdOI6sRD8louX9
	 Sh3SQzAluP6BO2BjKHbrHY2o49QX4mIRcnn++1JrlQMzG8uQGcdoihlAUVLJuacRaQkAa
	 Bf6myMi0wn1djr44IqKYpamO6ZBPvxGJU0EUJrSfJb1NrwHwgKGPT1m94PQU9UVcK2HJ+
	 icZ+XRvmkjZCi3rWvNpNVPhslpJAFZGybW0e1jmZnnzCg2+FjQS/DGKjuyLeWAYsnXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lAbEU06t6yB1WpgDFAUTDQtQHQSYhJtYX9VFQsMwTcg=;
	b=Mky4cjfFQa5oH4RxOtf5De0on8eUomUQkvZmyOOOAX0luSECvUAb9PRO4pe5IK+Fvs59
	 be/NtsD0Kk4TXUxnXe3I7JAgcdInwWL2YIIb7HXAYMWlGTuTpx8zU7OEZdPDrNOu+my/U
	 bBWLaHvt6bgr3sLdfh1u/l7GKerPz0nK3fzxLFJXY901IuV+Q2uI4necabvGfc9w6xAN+
	 0U8p66lIMM9QWeXRjynDDr0oQ66j/GxKx0azQjB2aMbrtNdiUtx2jj15VfXtJjT2WAPKQ
	 O8Hj2h5KHGP2VM4yD3csy2p+n9QYCnpwrUaKZnEQPAyQ9jrKosFdVrtrg5XqkogF5dA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964708;
	bh=lAbEU06t6yB1WpgDFAUTDQtQHQSYhJtYX9VFQsMwTcg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jyYg9/8MgQGqpWJlT3QcVpXkkknvMB1reGZh+8UlpSbCVp4PnI5WWvfq14mz9RO+p
	 SNCYV24hZXlbK3NlfCK/yXxg0wdPiPAhhLA2pELI6wT/6i2EWJ3R4PFqs3L6VyPHu2
	 XzruyyHr67uhsn+Hym/ok7x700v0BWTBsrkaAf+Mk6HomXFC9Pg/y73FnmJ4iOO+8k
	 0f0DDN1+J7n8ANB3y63WkvWqo92jmPoPqZ8fR+BeJyVC4miJz48HqvNEgVYPw5SO1O
	 T+ZcXDcA+ZvHhbGxrvhhAIk2+h8lG2nJKabxmMv1r5TFV0af55i1UkyBTUDJAjjt4h
	 DiuVbn2jJFK0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EF4280E76;
	Tue, 22 Dec 2026 18:38:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2761B35E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0D1AA40198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iBZUKMQ6aDtX for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0D98C40098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UuEoMaXd
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0D98C40098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:24 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kixAVW283fQg4kixTWx1; Tue, 22 Dec 2026 19:38:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964704; bh=fJP8/RVRgj6ziUUrr4uph/rJeuWVQKeC/RIXJD5YfRQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UuEoMaXdo1U6lIjQQn20b3zDh9P7v8J+fJLCTNrLGQBhH8n6XyKlUJKw+ltCOD50I
 +98r3uu6bDL/vepi4xIaQTEVg7z81DYGsvkBMmwlWKgWWiqcynAXcE0igZKgUwmOQM
 Yl1D2Er1EdsQpsmQ3v9ujqR2iqwiO4Oaz7a8uLXwfFHZpk1NtSUzcJba2URb+rbDRc
 k/LgjK9C1xK8yduecwZkvkbl1J+9zPp0bymWvUwEgxqBTkoEXH7s2yd23LX9uEBLtJ
 64QcN0NW0E/ejavHINkobgEPN0grs9KZxK1CXwmHCDQdHO9a9mZchm7gRw59KqLL/l
 2dupuxFjw1RXQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: alexis.lothore@bootlin.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:24 +0100
Message-ID: <179796467184.2252777.8828650384568357864@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260210-python-packages-v1-1-6153f56421d4@bootlin.com>
References: <20260210-python-packages-v1-0-6153f56421d4@bootlin.com>
 <20260210-python-packages-v1-1-6153f56421d4@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMRmjtkrLpTh7ANOSGeR6M9vFAhf8HcvZ0+4M6E1pNYQgmA40czgq3El7YOUX20lr+xHrrDt6MFy+DdmfqKWXOQAdD6hgMgUYteYYHcAVGLw/gVQ/sEs
 6PS559hTeGlhAfNuFiPrzzvDGFr7KtosDLRTdzfVYbE51R1/8pxeORLaSMVhZWLvZHd5uIBAe9/7mjLcAkF+GLt9RMg9R4yEsQPjtRaWbVN0un89TMTSOjo0
 oAunykfYao4CT9W6o+xmclP9vZ9p9Tx6cZfinZt2a/4=
Subject: Re: [Buildroot] [PATCH 1/2] package/python-gevent: new package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexis,

> +	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8 # C++20

I reproduced an unmet BR2_PACKAGE_PYTHON_GREENLET dependency with an
internal x86-64 musl toolchain without C++. Please propagate
BR2_INSTALL_LIBSTDCPP and BR2_PACKAGE_PYTHON_GREENLET_ARCH_SUPPORTS, as
well as the NPTL and sync-4 requirements of libuv. Update the comment
and propagate these to 2/2 too.

> +	select BR2_PACKAGE_HOST_PYTHON_CYTHON # build time
> +	select BR2_PACKAGE_HOST_PYTHON_GREENLET # build time
> +	select BR2_PACKAGE_HOST_PYTHON_CFFI # build time
> +	select BR2_PACKAGE_PYTHON_GREENLET # runtime
> +	select BR2_PACKAGE_PYTHON_ZOPEEVENT # runtime
> +	select BR2_PACKAGE_PYTHON_ZOPE_INTERFACE # runtime

BR2_PACKAGE_HOST_PYTHON_CFFI and BR2_PACKAGE_PYTHON_ZOPEEVENT are
undefined on master. The host tools are already in the .mk dependencies.
Please drop their Kconfig selects and add a package for zope.event
before this patch. I booted a second QEMU image with your configuration.
A local greenlet returned the expected value, but python -c "import
gevent.events" failed at events.py:75.

ModuleNotFoundError: No module named "zope.event"

Please include this import in the test.

> +PYTHON_GEVENT_DEPENDENCIES = libev libuv host-python-greenlet host-python-cffi host-python-cython

With GEVENTSETUP_EMBED=0, _setupares.py links against cares. Please add
c-ares here so its headers and library are available when building with
per-package directories.

> +urls = ['www.google.com', 'www.example.com', 'www.python.org']
> +jobs = [gevent.spawn(socket.gethostbyname, url) for url in urls]
> +_ = gevent.joinall(jobs, timeout=2)

The submitted test passed in QEMU. Could you make it independent of
external DNS? joinall with a timeout can return without all jobs
completing, and exceptions in the greenlets are ignored. A local check
that passed here was

assert gevent.spawn(lambda: 42).get(timeout=5) == 42

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

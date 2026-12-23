Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7153606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hco1Ghki;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WHQvHTkw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91A1D810B7;
	Wed, 23 Dec 2026 21:50:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EsH8j6n_zT9Z; Wed, 23 Dec 2026 21:50:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B136A80F59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062604;
	b=k7hOqktfNVRVozlEmf6MEZp59p5eAY6hqz3YwMpygoZvITDkoibTlGg3zFqt+xeziHqe
	 5Z7SnSgrnvopleF4sWKMkm6yVHxrw7KM3goGrKjmvGB3E9tP1E3g+lM6A7NZgdKJ+VvVi
	 F6ZSRD7tnXVjd4HtNrNjTHueX+epKUnf0pSTNtNNaeHd3wdQCrbPiEzoDIGwZESzNTrCf
	 xAJwLIl9xygCjU8OKUjCkhoo1JJmB64x9Bgc5xpkKZX/p1J54DCBElIA3lFtN70rP7cD4
	 +rjP9/ddJKznCflW3JSqY2NN84lkRDZVm1tmDly54NGuL6Dw08jdpr2WfuboayGJfCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zI/vFokcRrCi9swNUwsM+gpHkfMS7X69z5lnKqRk2YE=;
	b=sphUNJWplKkRgugMQaoBMXeK2LznFmKFuWWcPXBlLL93liLW7Q3wbpP10uvoxLJxK0F9
	 rYyqNs+UPyNAvYcchKbBW59hkzdc2hg5lI1hzWYAmYcITbSJOu0NkA5rLbvmMsg1xinTp
	 YAdWkQvRsAn+/O0AvFA3vXJmqDW4kt9TXVPXkWvhBIc8RBUM4kiX4fEIzGj29lwUi7qLi
	 ax3vvHZkeFoAljNRkouqImN86gjNDiK13cDvY7qS+uyWoj30L6kE8iCbjFYlr5BAGlj4y
	 X0MLzSe5hyFKo8We7HMnUWDrZPIiOt7XUexkUAnXFnHPzh8EGQX+Dei48WzHGQGXGag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062604;
	bh=zI/vFokcRrCi9swNUwsM+gpHkfMS7X69z5lnKqRk2YE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hco1GhkilafNgr5jsCRkmNHShF/QPY+rwB+XmQhnl4yGyUnoy0Wng8sqp+GS2dEKR
	 HNt4vOTXTPUkvieW6vCjfMCimidJqQRRf0XxI//RphV/1j5vR2KuLbm5kd9WtT0oTT
	 N3yncu3w0h1GF0//lYXJ0KBz/qyzwOScfOUOdyhGL8dmFcer++3bhH2Ii1F+YuJrrD
	 KEfqpHEnJa72STxBcAoH0Fh0XgPIgkmsGvmfk/5DbU9fZswi6uNEB+FmIV56/uEOxP
	 YppqbNz9048Tio0PTlEuFiXFoiirMDFZIu8zr2zTOK4ZQ+7HH7RfRtC/G3f2apNX2J
	 YmUjqJakI5rxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B136A80F59;
	Wed, 23 Dec 2026 21:50:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 882742F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E262D403F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UBxRiuRkDESv for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:49:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D277D40AEB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WHQvHTkw
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D277D40AEB
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDXxpeQxkTaPgUDZxQkRH; Wed, 23 Dec 2026 22:49:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062594; bh=yalpJxzYdMBNvzFG6csNdENbs3kSXEimW+OhlU5mRxQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WHQvHTkw9IvzZSa1lQww2EJXP/wHMUCy9x/iPLA7c1EdwM2zTgCbQyHxPONcuPjmx
 bvSCezU4SztPOkJQkjhNfEhz7BqTy+IJgbvc7OlA1rjBT6+NsYsh4/z8BkTGtjPtz7
 wkLUPO6TMuTq2zIbDt9SyfkRO97WTZmWWiHwtX0tmseulR6olAfhCr2wVITBTklrZ7
 mv0+Z+HyHAN/tz0YIB2O4zWGQPcl+2iiM5s/QTUKIbdwOPNI/y0A6q6+xn80OLWOs0
 nXxUEznKn7rTihsgQRrdeMHyHUxVIKjCajD+t+Nh+RpVWWbevEdVa3LGtXeWYh+NgM
 Xv5SrIrXMCKXA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Boian Bonev <bbonev@ipacct.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250202200824.2157-1-bbonev@ipacct.com>
References: <20250202200824.2157-1-bbonev@ipacct.com>
Message-ID: <179806259350.1821916.797217914929298582@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:49:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH90FimQq95lhsi0dMyBZmo15hMSKD7CO0hM+oG78A024JHEDkH1WDZYKwTvgW3ODiSUjMTmYBzS2Tsytp45UyRaKu8eKc4JW3JPLktky3YoYlH6Ms60
 4RnsVsh75n3QGbtZoW4qH286mFixELQvLfoNsA36N4+fX9c3IFAqcdtUinSBTArcl+KJFZepTgCAkXuRTCd+CQ/zKokSi3abEWAxZX8DrahYQ7F6PDaVftNr
 u5knN+5aU7c6l1JzM7a6/5EqYn5vJdQ4QKunJbLtmAY=
Subject: Re: [Buildroot] [PATCH] Add yascreen library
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Boian,

> +define YASCREEN_INSTALL_STAGING_CMDS
> +	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DESTDIR="$(STAGING_DIR)" PREFIX=/usr install

With the Bootlin ARMv7 glibc toolchain I get "strip: Unable to recognise
the format of the input file" at Makefile.main:136. Upstream runs
install -Ds on the shared library, which invokes the host strip.
Removing -s from the upstream install rules locally let me install the
library and build bpfmon. Could you carry that fix and submit it
upstream? Buildroot handles stripping during target finalization.

> +define HOST_YASCREEN_INSTALL_CMDS
> +	$(HOST_MAKE_ENV) $(MAKE) -C $(@D) PREFIX=/usr install

This would install directly into /usr on the build machine. Is there a
host consumer? If not, please drop the host variant. Otherwise please
install under HOST_DIR. Please also wrap the Config.in help text as
reported by utils/check-package and use "package/yascreen: new package"
as the subject.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

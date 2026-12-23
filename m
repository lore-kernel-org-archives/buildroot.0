Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B033606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G9IWlJTq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mHXqUk7H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E79BC40BD9;
	Wed, 23 Dec 2026 21:26:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RRxVxfHLbQH5; Wed, 23 Dec 2026 21:26:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1672040B85
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061173;
	b=h2afr7a5t3GLkXc435R2z1yU2UFrZcNJXeuP+J/TJ4auDBuXjOn1XKPyB8umuPm4r6XJ
	 DHRN2wQcSdh9D60uHnNAqcyKBLIxWaVq6wU/aoZ4VINNx6tKHp/RpAzTnIcKrQxpl4FsE
	 rfYU58rH7HGYP5k1RwO5aqJMEO7AECDiQaubENw1G2Wz4tFxIl/4OI4W79iI7I1L7ba9A
	 TiNfC3d357vlMLRkhG9aebCxByBtpmxt54/x3oRQQ8f1ZT2HIvRP4TCEeoPBWqTDiyYW0
	 8HqQZOZDgUVw0CtmFuOT7xtJc2ps/bBHc/NYdNzWS8vq7V8vUQhta3mZhgRCW8ncuJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061173;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ubLImSgaONaV9q+/iaKExksUw4UlmJzPg5l3Dm3hoW4=;
	b=VQDFXSAu7au75oqU65fJSGkhdS/ZKkhp2p89E1PubzIBY2CK8K79qUJ+ynpDiqL8SEDV
	 pZHKc0yiTBEH6YSDxWg6mzW8c1/ZHTSx+VxSzut7LTvQUiGmduz3L5cHS360L8iX0M9+W
	 GF95wx8Dkcpi1rwiQFi0Uz4pFzzCVFQ2vbMQhpzwSYHGBYIYh9X/Agkla+otZFltZsjrM
	 zEBDuabBHZwQsMjFYDrZV+H4v/0AZCkYpjYAMKzHoJ/lOaRfTkQWYp85L8qB8MbtCFb66
	 ZGDQ44PFW2Biy0bJeL+If9y8ZrnP8hSfn6G+PMp3KvQ+h/XqTIMdJYEev1pjlpF+Uhg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061173;
	bh=ubLImSgaONaV9q+/iaKExksUw4UlmJzPg5l3Dm3hoW4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G9IWlJTqy62WmhgBSyoXVuVrj5wlZIV1Y3u9bgxC9+hrvE4v2BUbbbIsfVk4bdKp3
	 8Z/YHMeZRep9Y/9AoY9PgPiOvfyoKjRStmQiPpXMYEBB8YDYQoIMz2MJtxYXeB0w5V
	 wyXu/k4/sVvq8EYgHQzNa78dqWl/k5+mUAb/YwLtVYWIrMXAFWHsTyBrJzIPV1x3Wz
	 6CfFf/L3RFNSTt1uX4/d7SR3qx75PXDm5ZmmLPJ2FYsGiSh5Y18BQQ4sE6mktSbTB/
	 dYQee+Khe+u3h3sRv9bGeT37qtftjV3pNrQT8J51FWSHU/BTwQBJI7MTXK9en2LPW5
	 etHHpalghOdew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1672040B85;
	Wed, 23 Dec 2026 21:26:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D42313C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B9F4480F76
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vSDSlaAgwtka for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E372080F55
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mHXqUk7H
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E372080F55
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:03 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqTxSAPjFSE1gTqUxPhir; Wed, 23 Dec 2026 22:26:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061162; bh=9oGJcEZe6VlhQDTeismjJtpxbIrI1fg2NgHoFq7xK6w=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mHXqUk7HTwhlx2ZQpRSe+H4nHMaMokBgGMXpoyQdz4EqNyGreYZc+ixPSa6UGBbyL
 Q57tQYbJWOb59xnPW7J2iaFAg7pGI1G9TgGYTsRFmNoshcluEB2e9TdkDLwlhxGnmF
 pqSbdA/kjIxlVAP3ct8fShrnYRPVN302566j/8OkA5hZHswHulUCWNJK0/Mp1fcDSY
 flweOjZ9Y0Oi3lckuhSiCIskMDDgfVTtgb6C3DpOTyczRjCdmFA2dj6h+Ay9+HZ/jI
 /9xbcPdd4Dgw/+hIIHGiUB0oUTiYswLJOR5OU3J+1umXLIwDUKhCEudA6mqyngfdV2
 WHuCfeOaTObAQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261005223811.2094796-2-james.hilliard1@gmail.com>
References: <20261005223811.2094796-1-james.hilliard1@gmail.com>
 <20261005223811.2094796-2-james.hilliard1@gmail.com>
Message-ID: <179806116200.1039469.6621272043198234304@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAWrhgHelCDD9RSofjzC2GJulZBcL8xY6U0lK8bWILsSsGfMQmhOQ/wjDQMgQ087GsTsC9YRiBAPfcC4buH/uAMyhwekapcX9WcrsMUDrD8P7avYnt6V
 fyyLsmMxntqq158sGUJbKS/qugvlcoxbKgf+3Y6fBVWlDAMLf/ZEGt7OoPQyoSw8dX9gxfHYOw68bl5bVGqeN5hmaTJY5Et87Y0HZhNglYDA4LUOo8456+aQ
 uk6vSH28qipqS7BFnpsDnvCzxhnCF8tgFEBAhDkjqNQ=
Subject: Re: [Buildroot] [PATCH 2/5] package/pkg-meson: share cross-file
 generation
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +$(1)_FCFLAGS ?= $$(TARGET_FCFLAGS)

I exercised the shared generator with the SciPy recipe and
PYTHON_SCIPY_FCFLAGS=-O1. The generated file contained the Fortran
override and the target NumPy include directory. That checks both the
package flag override and the extra properties path.

> +  +cross-compile.conf+ file +fortran_args+ property. By default, the value of

Small nit, the generated file is called cross-compilation.conf.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

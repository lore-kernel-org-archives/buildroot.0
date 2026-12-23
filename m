Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EAC606A336
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nEHmJ5YJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UM608/Fx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A242981094;
	Wed, 23 Dec 2026 22:59:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0c27KrIv81tR; Wed, 23 Dec 2026 22:59:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C518081097
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066792;
	b=Nr+E56/kLWDglNCCA6TEcmXBjQxqmDq6jST9jUzR/w+wjhLvWTIfUBQAfKBcW53/9rp0
	 pyfCUl+hPam4RHlqVJKvXvCaKjePEilOOK41RrZ0ufVQpo1PfuQPwpKvey1BoqRXJJToP
	 hJVBUsO8XliE5T9ajh8Vw6m6bKgM9/roRT2pLUZpkCRlGT7tn43QyKrRyvwIHHBl7cQfi
	 Drwx8iVYmDxlFMd503pZL2Fku6dYlN+ljR4sUmIh5v3Tr2nh+5hyKxF7I2Q85E8zT1XMl
	 1zs4KWwiHCB+Ta+I0NmkPd0oABNdYNm+7b/bmSfWXKlwlEEB3bI8WY/NGIyFVHGTytg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066792;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2Gyo04xZqsVzIbvlrkAG6PBOiopMO7p7e7rLmDh0zs4=;
	b=eRZsrXgCkWENJgPkJc9mOs1Ou/Wp/EzZFhvgpczoisXyHa10HzHdOPtIsuxCHShJY9Sj
	 GdZXd5f5hbEPSncEQ4Ycpij9jv/JQnIudWmmMyU08HobTs6/4gNPPeS4F/Z9+njFkBBuP
	 R4zBPJkGl5ipk2Nud4mNMCdeYPpA7oFLQU4+pnek44sxbh9rEExWcEIq0AvX91S4YaJ60
	 k22TD6Xc4og1XBXvNJuWxo816ARZd/qUjVSB34DHmNTGIN3aqyuEsBlWV0G5AgPOBYBvN
	 P6sDOvSXqAi0mr4ys9/PDBj5VD23jqSQ+B7RzFggc9E2ANuAruHNmDa87tmn0xWtsBQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="UM608/Fx";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066792;
	bh=2Gyo04xZqsVzIbvlrkAG6PBOiopMO7p7e7rLmDh0zs4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nEHmJ5YJ0GP60U4+O+IjEiNwDluAljyyuswZLivOjT+HjYW8bCplMxACgMnJUyPp9
	 JYLelEtLszmyRXROunNdJKWnEJidyM82FeA8+69DTqB1N68Ri9YDYtGrXYQA0aGOI0
	 xKS5sKXUHzSSMiwjuBdvHB2iBGUcA9SCeS1r0rgnQ9UcpJrfmiLDYg97p7JH+VtIx5
	 gzE8lH41rW5Ni/eY45jgq5Y9lh/iDXbDZEBFvdberJAEAFy8FSRv0QtYv7bUFE8U/O
	 X5Zj2iAu8C8xjFDnj2KGgYHpTruGo4e3Uvvfc4+Mb0xvUec0dd9AdXI7TwmcbG8WZp
	 DRIZHwhXfDVgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C518081097;
	Wed, 23 Dec 2026 22:59:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 27AE32A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 197E981097
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wYxM7xdzomy6 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3814D81094
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UM608/Fx
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3814D81094
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:49 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJExSiDFFSE1gVJExPwt5; Wed, 23 Dec 2026 23:59:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066788; bh=+7W3gu5gTkIKXh2OACGOSCm6axXU62Bd8/IfHc0soDQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UM608/FxT7TFjEEjZC2fMlSVtwlJGpd/dZYADT9jxj5q0bOCABCVpmWd7wVsJ9YYu
 VMOPyxM3AIEWzVRzjNBaqIEfJi+Wud4OwEsUILZBMEVV8Uosf+9xTsPANCe1Ot6y39
 0MOS2kGtCT1zjdXti0AxcByVRw0GGgjsUQXzfY3MPm++rFF1VWzc9wBfBIbzgs2qLt
 aiK2XSZafvnvkdbU/Xb3JJsK2oGgrlAn6n0T8Ii4kg61wyDJGlR2yuXo+O1zUv7Ovv
 ThnmkZRv8QUJMBjlfWMfy8PvT3poQY4F5ykHY2UwSFJkkKjowT0V/ZzdLjQH8oLwl0
 AKTul2gWiidJQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20250612094157.680899-2-ps.report@gmx.net>
References: <20250612094157.680899-1-ps.report@gmx.net>
 <20250612094157.680899-2-ps.report@gmx.net>
Message-ID: <179806678886.962175.9465756107228725149@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCcmL9Q+tXuLU0T/zik07jnMO5TJJJ9xHV+o9qBBK2cX28yobVbLXlFxS68FYgzNHscDTEWQHxMtqhniixGFIWhlJ7DD9NVlCf0d3e/O2K+wmPEyHIvE
 lffqHPb3kUPH9EEzNo2GyRiFV8uZJXowta4ZLsoqm/gAb5KQDyQWz0YCCpBK5r63vRUfKxGLdLc7FYnAFT3vdnhO1Z+ko3guoKDqyb7I5HhPwmIECwhl+G35
 O5406eiajRi8VIaii3BpvbLIn9s3jGiuYjlhz5PhGAc=
Subject: Re: [Buildroot] [PATCH v1 2/2] package/mongoose: add
 builtin/wolfssl TLS support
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

> +MONGOOSE_CFLAGS += -DMG_TLS=MG_TLS_WOLFSSL

I built the builtin variant on ARMv7 glibc. With the wolfSSL option on
the same toolchain, wolfSSL builds but Mongoose 7.24 fails at
mongoose.h:3325 with 'openssl/err.h: No such file or directory'. Adding
-I<sysroot>/usr/include/wolfssl let the compiler find err.h, but
BIO_METHOD, SSL_CTX and SSL were still unknown. Please check the wolfSSL
compatibility headers and include path and retest with OpenSSL absent so
an unrelated package cannot mask the issue.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

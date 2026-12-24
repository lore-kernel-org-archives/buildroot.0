Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06164606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CGZTgkdD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gQP4uN01
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5B6440D0B;
	Thu, 24 Dec 2026 07:42:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oocuIak8RO6v; Thu, 24 Dec 2026 07:42:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0024C40D19
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098170;
	b=XjU5/Hco/Kf124ko8F1kesNRYgtWauMlKN1uBYibTPH7OE4ACDTRKsVPT5wWc1ZuI1Fw
	 e2Ij9EyD1d6Rst4+TvvO/jM/mz9/yGwXtpDoWzAoNYn5gf0ky6vxRqgRUObuU155Mn+jS
	 6+ftskci8pod4GFu7reYft0bIXoy8IKqW8yBnPqh68IroEZ9D80geTPBWLclOsPQVSpQo
	 bCTqCUwdyXbqyZUGtVfZ3D9mH7MfK0cIjqk6ewanBnz8TI11iyfe8Jk4Lpr5QAqwadL/x
	 olnUEPwJQX+eWTExXzQEVyKJpfsH4DyOraqov674/Lz/1euTPmk6WMnd1+CqbAHw9eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098170;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CrZNIjWUgIIGIj1kOQeFWTz5tHL+g7G3akD3/WyowR0=;
	b=qD6mRVfYGJtvSMOgJ8t/Th1FHERg/MuW4rN7vUmCIspTEfAhlVaAVVyI8ukFcyNVcLwN
	 wZkdVz9ZvY/TmVVDw4NAiLoTyZH0E2BhtgTtx4buuS7EAe+mTUCNepZSPW9W8wkaKNGDZ
	 cdxhQM/HGwS6qNnkmsXwC7UUYM/gJqvgxNwkbICakoDJ4Tbqi9TgSuwHaogErqGe1XjvZ
	 pwVZYPVCQJsx4f1BqVfnQnvLa5NcXpV4RWwxd+QXe01E+H1inSrGGBnNAquHzLC72i+be
	 vKgDLoHLEPyIOMFGfk00QbdTwqAPXmBt96v80CdM6SPGJ7W+avZEs6IBdkYIi1YOP6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098170;
	bh=CrZNIjWUgIIGIj1kOQeFWTz5tHL+g7G3akD3/WyowR0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CGZTgkdDwd+oHK+fnJpAtVzy54lhRABmfwq/PN/R2pMtMfZFvH3Fu42GFwm/i1g44
	 ZYZpqqOU37FdQsO+JzFzy/Mv551CHvhv9mmDt14ZAoIRljQ88KFQgCtDhDWCPgRZZG
	 Q6oS8ssTuvzz62Mb/YKQAdq5IBywq/25vuYS037x65O46KtaioY3sCCmlGi0DXDsrf
	 8n9r9cZWmoPe0mhitLmAAkD6XoS0v94X4o6c8rkc7oaZXFLHZHPTL6tF6CHB8Xxf5I
	 SXO5vDrvgqolxwpocD6YUrS/OwxE7hyVcZcAUcudwk1QcyESNpv2jZgQwZrkVg7Zld
	 Gc7MY9QqxHV/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0024C40D19;
	Thu, 24 Dec 2026 07:42:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EDF7D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 84E8780FBC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ntgP687VWcz5 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9EE4580FBA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gQP4uN01
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9EE4580FBA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:46 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdTJxJ2R3iOfWgdTKx6jiu; Thu, 24 Dec 2026 08:42:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098166; bh=mvQofegT84Unmm9LvT6x221mq2jY0ScOrnTqsvTOdRs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=gQP4uN01csd6ndaCmCcqX7JbRhb2LsfiepGPmE0kdDjme1llpUDGzjZ+QyqJhnSuX
 WRQoxkTnaQ3UZi7IkaImDtpT1AAJbrthP4b6I/JZGoCNRda056vC3PH/Y95j2/sroe
 yCpm6AqdbIxJ/Sd0lYmulrbUhj1BVTsjFyYxhuSt1tU10YX6o+p2UNqwEKoqAqBrGV
 BSp82SA9Tgk4Q8yUeeOCINWdUi4iUNV9R7eXIxWvjqrM5R7t1jcVAcU+gs/GPOLV15
 RViqmUQsxFEr04vfbwpVPiR/xYoeb3pWeKElHCERO7AN57jxtjP8x9y82FUICp0gAn
 f6NeFVqbyoA+g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Sergey Bobrenok <bobrofon@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240606154920.1571261-1-bobrofon@gmail.com>
References: <20240606154920.1571261-1-bobrofon@gmail.com>
Message-ID: <179809816631.598798.454837990169883644@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfA08zvEZP91InKRn5UOTsQ63lOXV0QwiXMQFF0aM8E33t/Lr18KQw4CyBvq8Ly0jgOW5wxwoDgN2CSwEUqeEfH89PVHMIX1vAAJ4ELG//cXLZzoOTOzk
 a/iPH2ETXNOCMJotE+YruO0mSX3oTop2sz7W+R8n7nK4ujJ8DYgklJEpYGPochI3rjDCcI911xxLOqdCZkrWEfSuwJ1ympfzjJDUFDhJf+kjmETf6yO+QQwo
 /shSj1SPcgoHaD08N4BVdJXj9ndgEZB8h8wtcvMv/yY=
Subject: Re: [Buildroot] [PATCH 1/1] package/sdbus-cpp: use basu on systems
 without systemd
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

Hi Sergey,

> +SDBUS_CPP_DEPENDENCIES += basu
> +SDBUS_CPP_CONF_OPTS += -DSDBUSCPP_SDBUS_LIB=basu

I rebased this on master and built sdbus-c++ 2.3.1 with the Bootlin
ARMv7 glibc toolchain and systemd disabled. Kconfig selected basu and
readelf showed libbasu.so.0 in the installed libsdbus-c++.so dependency
list. I tested the basu path only.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

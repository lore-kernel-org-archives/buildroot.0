Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EC5606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 23:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K8jr39KA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LrKD0aRj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02C7A80E49;
	Thu, 24 Dec 2026 23:24:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B9JvaE8GzQsh; Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A9E4380C77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798154652;
	b=bz0fCOMtmvbVDjiqnVlX5WaWNpWA9/ydvB1fEWgODcs2XqiCCy5VxKLQdI88Iso0IwAO
	 LxvnK0bDTtWgzGTrLgBDOUsrar5f1RIuL8CHgcAPonGS7o6wVAlqIaRDV0WVUQcYOqFAW
	 6LZVJAUW8h60zArzt/WSC/fCvYJg20o7RM0i4fL2LyY7xpUXVB8Jhuvj+5jb+zyV1rAtN
	 0U6Xn2U1rEpP7Qfn1kJTKMmLTBi1jjsw2jIMWB9ba/0mh4+pE7RZxYiE2Yg3vyUKLMGuk
	 gq/fvIQo2R85rPGAcZJ41YxlmfvcZDq8qJp2JzFWYDvnirjUifnjwOuQ+HZIq4j7mDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154652;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=0BtR48I3dE67mWSebRSCazj+oS+6+LYzneM9CD85IHI=;
	b=ID7vtzwjVEEWX6MbWiryMgxNKytK77q6HRmjMRdrBMOkikVAeRXQFQaI8Ml3CDSTK8yp
	 GEEzpfi7Gyu+fp+wzvkiIPMvgyrBn2y8fivm4P71fYvr8cWQCoP7PlMx58BYGMRZS/hwA
	 sUEyieiXRHD/LZ/IZ1Xzoi272SMX6GvsIhJfXtyw7FKn/pRKLvv65JPp2uPir8MrkTz9L
	 v9PkoE4yazrqFdgIj3E/Z4qGUkGKdkF7DRdT7mZxKGKGR/ZK0zTw2x3l3voo4my4WjMVH
	 vuGbmfgri33Yn+gXjmdz5XllxGsHQIcmRuKfxodMZ8+slvquBJeqLPFeECL95Y5qCkg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798154652;
	bh=0BtR48I3dE67mWSebRSCazj+oS+6+LYzneM9CD85IHI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K8jr39KAmdOjP32Q3O0TOhJWuhwRUjDgqQ//J7+kSABn9K4NNMX1ivGDtzVqTEWxC
	 hUdOww+3/yhYc/5VMnXO4QUSxmthYJZRBhsFtc8kLTAmHNUO7mIwTKxLSFUB36TJw2
	 +uDeKNgrN9yrJMKcDHBkkG5OCdf3AxW3rTwZfgrlMqsb9uxOqcbU9M8++jAFcF/RKU
	 9kDhlPn8VuG4qRQZjT2pKyxkeU2vG7f3z6hrPctQAtH3PFyFa400P3/s7CLpYOe6/v
	 JFUrXJBjMZhfMmYQZHU82MzRzxuroEk4jWg95Cu2KYoBmq6VShwpWOsFXgtBdkNMVp
	 /PxWPabT3S20g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9E4380C77;
	Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 93610330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8229B40048
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hBmerbPBVV5J for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 23:24:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A199E400AE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LrKD0aRj
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A199E400AE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gsAHx2O9L3CCZgsAHxaxmt; Fri, 25 Dec 2026 00:24:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798154645; bh=T8YQKS/Nnz6mkCjRmtUoc5hHtJTi8b//rInxZxjPzlk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=LrKD0aRjBhMxNyid2oC120I5A44t8heAuxS+Br0YsRqMubWs+DpMXGMAI6YXr2X+v
 m56PuGb3SV7kaoj/CLbtlUOozubKYIKYWBqJCwDY7Gah1B5WlJ5h7EesK9G1f38uDg
 k5ZFQmNehGubUEx4wUxoOh9Bh9Rd6u4bnnaohx0uN+kIyG6Eh3OBx5pJ0gPdzkwac/
 88Z/uZIjGZpNJQ2oIOgo4S8XJhyvhaoToDV4/p+eZL5HrenTsLknX0S6lmJ+9tiEUX
 g/lK5xSZ5s+JXyZZTlYhtrR/maPjMXBN8Fz/0/ic71Ri8nLADyYtN1p/1II7LS3ENK
 +jeDwvSwtN2Sw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: baxiche su <baxiche@gmail.com>
Cc: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 00:24:05 +0100
Message-ID: <179815464567.3095649.2428898888269456@benettiengineering.com>
In-Reply-To: <179812105330.3799525.9940296405998747161@benettiengineering.com>
References: <20241204065454.35581-1-baxiche@gmail.com>
 <179812105330.3799525.9940296405998747161@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDagD8OS4X14/SMb2JIWSl/2RswhxdJ0eLlgNbcTiijHWP64AOxOXim4u/mQpOpNLgXUPVv61Sw95NZZ+kcPKxO4dXgXLCewbmF57DXvQhpclZK9ua/5
 DkG4CDdbmkjbz9zJcas8vURtwQX8qZgrh6ZeiQYudtnRncMrp6Y8nz/QoYPsaufQSYx1bEymcEmcwOZM78kR2eiy8gZqQcuVdwy6D9wyribnNpbOtqOINuvA
 QSdNLWo7l/5kf0BkM/cGpuI2ZnTwsRfcigoqtDju7+c=
Subject: Re: [Buildroot] [PATCH 1/1] package/ffmpeg: add vulkan dependency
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

Hi baxiche,

My Reviewed-by was wrong, please ignore it. I had only run configure.

> +ifeq ($(BR2_PACKAGE_VULKAN_HEADERS),y)

The headers are enough to build, but ffmpeg opens libvulkan.so.1 at
runtime. Without it on the target, "ffmpeg -init_hw_device vulkan" says:

    Unable to open the libvulkan library!

So this should depend on vulkan-loader, which also brings in the
headers:

    ifeq ($(BR2_PACKAGE_VULKAN_LOADER),y)
    FFMPEG_CONF_OPTS += --enable-vulkan
    FFMPEG_DEPENDENCIES += vulkan-loader
    else
    FFMPEG_CONF_OPTS += --disable-vulkan
    endif

I built ffmpeg 9.1 this way for x86-64 glibc and it finds the library.
It then stops because I had no Vulkan driver there, so I have not
tested decoding or encoding.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

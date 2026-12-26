Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E7F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SyHcFHnd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QR8Nhm0U
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98CE46060C;
	Sat, 26 Dec 2026 20:06:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O8YpNOSlSzj7; Sat, 26 Dec 2026 20:06:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C97586065D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315610;
	b=Pum+d2kApT/+UVU4X+/6dMsl3XCFDbsGJAVAXgC9GOIJQwPCOUWAjNSyx2/aqeFd4w04
	 LIgIrhdY/KmNOA0zkfDEPyyAF0fB6RdIsenTmCvQwTGMiZEh/lQUH3/VrD7yjIkXQAe+b
	 5WtbocJPvBMCdBuBp6UxIiMMF1Wfbki7W7+ThH5neUJns75q7opl96myp+2v0GLCysjAy
	 peJlXWcYvZUIfsJFKKIeYXjyYx0aMQf7JtyeiU1A5EdwXeeCaR8l2jCQ5iB1dWnHSJreE
	 JBV62ojEAeUZKis3RMRTsOZ7NyvByXVpaXZkdZ/01V8G/kSGl3NFrBFkQUIsHaOInVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315610;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	b=mEkiW8xYX0RSnGUJVH50tGyDfMmVYUIPS2hhBI0MgyIl1DWVu4btREjNoZtan1FVdsMS
	 z26AQXPv+9TNSSweziIQMZ9mfTEK4nLL/vgOW7h0MHZYHbf3jYLAGBwWBhkQnCVnmQDn6
	 8o59lpWE0q1QO8fwtWMgCCp8lT9njClO751j44pbII/lJojQFrd8MCtKFIQmOfWwANBM/
	 bSOJTF4uvjHqr0isQ7WUlhdFIEcij1J9MuUodjbbljJoo+8BZyQKH1fNxE3xLnmyvBMPZ
	 214HAwgDW0Z4M3dlZ4H4t0bLRRYwzKsztlkOBOY37w/Flf2X6CQEhLPZ/1w+fub6rWQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315610;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SyHcFHndHxPdjwBxViU4yWJrGwDFGXIorhIcOpDEtBHlMdzzYaScMkG+AWXcmqUcX
	 TN888LWeW01TzWfBmE1QQB2JX8lCCZ2ZINxthFPS2xE/b6rqGMQEONKKLokufFFn5Y
	 6vex6Nz/0MXaO/eJ5tGajCR1oN+75Wbuq8Lo/hIw6bNvJMA6SFJOI2m1h1acEaCaqJ
	 OtGDO7bb7CyvAUS22KoZqag5NzQpY/XjvO1V9K/WkX/9/RNMZeUNLZ4GQ3O+aHdjg/
	 qrvuNmyeVhAVhC0b5jV1ZlRAgsTxbRdb2/tyuloCXX8vhwZcPVbxdmBpzCHPu3pjLc
	 kD75I9uvp7KtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C97586065D;
	Sat, 26 Dec 2026 20:06:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2589443
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0B797809E7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AwdwLYaEcMb6 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 33DA0802AC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QR8Nhm0U
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 33DA0802AC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2NxHzDNbYILhY2Oxi17U; Sat, 26 Dec 2026 21:06:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315604; bh=X5MtYRGRJwTLmLRjy5MJFTeRWjcT/RN5GcbVAu+dtCk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QR8Nhm0UMclRPpx1os5j+LNdgcYHBTG9+htVJAA/6+og1UF1jD5sUMaxhHvBpWSxD
 mIEFRwMdWEE0/lGURsRLDToQ2QGjBGTy5jNukkHkzTwTvDA2B6G++vAGiCrWd8s/5+
 +vs7wiJUzfDiCOy3vNNLmdSQ/muWYaI/EW+iKn1HhkxOZ+j55jQhBjC+bIykMEgQ/i
 nJl6L1Yhuaxc/TUPkoyiPVbKh9yNtepjK6VV2cbpU1EYnOzQZhVeos9M5qEZCuOGmn
 yUvmeeJa8h7v2cGVWhbs6jo3cXIryCiLE2Ui2bHf6ANmA8wJbX1egKtdwbKHuGce2q
 JXizcLufTy2oA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261122084836.2321898-1-bernd@kuhls.net>
References: <20261122084836.2321898-1-bernd@kuhls.net>
Message-ID: <179831560454.1338684.6120809790486112818@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAyldjF3KXBcqJd9F2g+bpw9RBc7jgw7kIgz/C63Q85Q7wRpHTudV4oD3MuLKqL5k1kJofwWagKotxeRim3Isf996DjR2AaTnGelO5h46TLutvNlDLQw
 P5u6HN1EYQYmzy63Zhu6HWgLr4LXeEl4KhiU7LYZkwnRqnCNWsRFqrypkMpsOllXbUqN/GuC3t44sFx4y67AkPK1kvfRLQwR0YBO9ZWcGpm2fu7DNXZ8zHVs
 wRnb+sj0qkrku34kREiAOT5l+2XIm6nJBJ0cSd86Vuk=
Subject: Re: [Buildroot] [PATCH 1/1] package/libv4l: disable wrappers for
 uClibc-ng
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

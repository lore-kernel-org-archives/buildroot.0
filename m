Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAD2606A32F
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 21:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gzZ06Imh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A8ACA607B9;
	Mon, 30 Nov 2026 21:34:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JwBQWER5hj2p; Mon, 30 Nov 2026 21:34:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B9D0360715
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796074467;
	b=VlLjLBTkgVMIZurzgOFuMuzLzzu4tKrkqBZ69T+6CAV9eqWLpTev8w0Uqhsb1sBmrw1j
	 4FIlZYwa/bV4tqOeH4dK/L6iAnufdc04UxTHJRk9fLTRKNQVbMXz9LTo9Hc8+irgvRcpC
	 3rn/KGTkluZf3pCRZLbiPFmLxyXuAKaNRupLPw8DVt5MxUn8UwkcV3cJKmjAoW6w/ai7/
	 wjnb51++D2rDcNsP/51r0peTmX2GkYQIf2JMH6QcDJQ8z8fkZiPJdA87hEk9Gl5Xfm5ma
	 ZT66RIf/M/+AZwJsJWlqL4WIUaJLoCYkNQxP71Csw7hh/sTc1yPgav25DZcNH/8+nEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796074467;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=2vG2jKuLeD2eOBqxlTYVSCLuXRGcObhj4IEv1aeX0sM=;
	b=A0T/35B4SIDya7CmEHekbJITpa/HbmNVNdqm5KKX5cikA6h8z2ig8SAbU2Iq7P5IsWRK
	 STQ7Vh5Dqdi2SWC/9z/BDLnCjHBhIcyN6WWxor5b1YRiuln0eUIwaE+k5a4cxEcXIoeCK
	 ItcRrZnJJoMHQqvf8QeqkQAW/n/rrOxD46iio0oe/mQRIZ3Xr4EmXxMZ6EHVZyUpmAt66
	 OsM+8vecK2T4w+jIBf59riHlByS8xjiaNJIMGZjrw7QFseZrcmGmNnvCabAnV1oLKHhUk
	 yA0Kp3iV8cp2lzMfmKdqUrxuVv/Dt4Vg9Q0An3cXs+kIgxJDapaZJk4va5nJIf7n9XQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796074467;
	bh=2vG2jKuLeD2eOBqxlTYVSCLuXRGcObhj4IEv1aeX0sM=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gzZ06ImhGlCfE3Hj11ADmw30+P8ufIY22CkZNR9vW4zrWYUx/f9x41lPpXR3WcsV6
	 tTfIZ7vOscOta3wOI6cRpc6IH0+PuuemPLz1lwp7cSexl20IGEaGXse+k48YWJcFJn
	 cNcLDszZSRI0Td3wOcDVTK4K2trKYdmeIW5JV7qdVrrvhBzoK89UUH3D42ttQcBOf6
	 8s87UmNs95JzDKAhFuv27S80b5r+V1+Cbdsr6XsTAVycwi+BR4Jdm3VtmHQPBZsvBn
	 A/XCo9uDragaVPpSNo/pG1qspiWYhzHkZGrUtNg9wPlRWeWLiVvMlkD4xm+RkRqAsH
	 4RStk4UqfwZ7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9D0360715;
	Mon, 30 Nov 2026 21:34:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A71F8325
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:34:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 921FF80C53
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:34:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uZYPd9K3-Vt7 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 21:34:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F68F80C4D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0F68F80C4D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:34:23 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 482165FFB4;
 Mon, 30 Nov 2026 22:34:18 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 30 Nov 2026 22:34:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 22:34:18 +0100
To: Sebastian Michel <sebastian.michel@oss.othermo.de>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261127133434.3434822-1-sebastian.michel@oss.othermo.de>
References: <20261127133434.3434822-1-sebastian.michel@oss.othermo.de>
User-Agent: Webmail Free/1.6.22
Message-ID: <d868ab452c86aff9516a0189c608e8cf@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-udsoncan: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/2026 14:34, Sebastian Michel wrote:
> Add Python library of the Unified Diagnostic Services
> (UDS) protocol (ISO 14229).
> 
> https://github.com/pylessard/python-udsoncan
> 
> Add a runtime test covering request and response encoding
> and decoding.
> 
> Signed-off-by: Sebastian Michel <sebastian.michel@oss.othermo.de>

Applied to next, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44642606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k1IKCDHb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GZ890VOC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24275605FD;
	Sat, 26 Dec 2026 15:45:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WmF9EKRQjdCs; Sat, 26 Dec 2026 15:45:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 484266060D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299913;
	b=n8t8Y40Bn6rFJtJIIHI2fe3Off1nVI5sx0OzY4SCbP6lePNGPf/OrOZDRKxllQkNHwjJ
	 vBcFG5TC73lYK5oM1c3t/cxzSFjhuThkeZd5ibyP6Fk3MY3vm6ygmZ2Zfq5KfEKLqUqml
	 zya7TT+ZW8p7KwpkbGU9RcnoCKEPUbfoqKF8AB+Ewj9M9nnpTxnsXN9rTDrUlQC91tsFK
	 dsDLAYagmme19wta8F9BN026BtZWgpNFIIiPMlrQDMA9Vci1f0AMj0e8PUgdRZfaYa3/d
	 d2nCuyq9L/zjFgXitSmfPCM0SwBRDYpSvD8uztvGdzWQbta1fx/joSREmofBqscvVNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=TPy0xiTAGS0quiQU7kKy5TwRSKmNe4U9BFHwecmMP8g=;
	b=IC3/tVpbZa5EBm3RqOlqzgrJ7Pa0kRgOwkI31VRzdsuDa/4fAIKGy6uNW76AVfYJjkqT
	 kEW5h4r2XzyEdVGwn0qRrqkMUFbmv1FdmelWkXF2hcO4bsqF42ESEtxZ11eo9hYdtViQL
	 iOlavnJqXfH79riZsXGBBMMTQDsjIogwtbB1iiUvkDv9RETIhIpXxtmUnpfSFAWPB9sp8
	 EWIdIQuuBDSYdcV27KOpXophzwNNhnCbsd4GTDQcFpispvaeIffLsRvvU6a+DS7+tCHMf
	 A84c1JsvXjJrZX4CM9Ca4g/VoZvz0L/nH5svZhvImnLKjENF8P1zKxyQy3kzICPYVEg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299913;
	bh=TPy0xiTAGS0quiQU7kKy5TwRSKmNe4U9BFHwecmMP8g=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k1IKCDHbLx3xZCI+leWtOI7chmPvLCLEhjLekCrmfPP4ppU8+XRayX/KKhaWHC1KB
	 aASgFxwsd9cNdxhHCo/L+aug7CswGo5jbSEPwMms1Rj11ScBWQo/ekahUIaNzrTbrE
	 h00/dXpaXVUcXStMJGAgKJIrRaOucrbgqqqHsDN3o0uvYw9NZMmdNtg+CPVlmX+DLQ
	 ZcONeNEVugvNmFGuzDfAz6jSt41JRigQT0jEvHR4DiHOXooyZvcglggowoUqTWxYLm
	 2r+N0qwiKN3hrMqWXkzF/ZtsUuTpaSfY5P0IGI+EY82uRdXhc65pelCXkY7i2qPdqx
	 SlksKH1suzFwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 484266060D;
	Sat, 26 Dec 2026 15:45:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C904075
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AF794400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 88ASVPS-kpHX for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D36C0400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=GZ890VOC
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D36C0400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:08 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxCx8CkUct6mhTxExIZqB; Sat, 26 Dec 2026 16:45:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299908; bh=R7tZtYEsrGpWhPu6uJdAtoOkFKJMDEJtMzViC8dnZ8o=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=GZ890VOCyUFiF4UmCfEhOIXDOGLhOyKm0fbBYf5QnE8O6o4ton3DqTu6mikV8XoQC
 dfrpMti4FqLr7AdxBTnEoGXN2DhyBYLB7QQ5h+nZgnzK69x0yOENmAH1ewga3GW1d/
 SN/KSig/VPosICtadMh165D6HNyIfzpNt3gxdfYr/w2qPNIp5AnGcQsSB2fzXv7VQQ
 kp7n1xgPZJr4nbm91+eJVaIj7dbA89oLNsli35VkxHoqYTNVQXzb9XxFp54Bv9cnsw
 XLn0vHja2pnVehtgrnzDsP3Dv6yA2dnSIp7mHsvj9fnac/bNdXlUe+kbBidLh04N6V
 NtpTi5UUmVkTg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: tomas.mudrunka@gmail.com
Cc: buildroot@buildroot.org, aperez@igalia.com, thomas.petazzoni@bootlin.com
In-Reply-To: <20261113145201.2357363-4-tomas.mudrunka@gmail.com>
References: <20260324130037.1411867-1-tomas.mudrunka@gmail.com>
 <20261113145201.2357363-1-tomas.mudrunka@gmail.com>
 <20261113145201.2357363-4-tomas.mudrunka@gmail.com>
Date: Sat, 26 Dec 2026 16:45:08 +0100
Message-ID: <179829990845.3125045.11236392420934894362@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPTiAJoqHDJ8Mn1Ecfp29OTRN7AkNuendauRTAspfxkiksS14P2Ze7Br/J6tnUxmUmiHhZhT17/Xh5lwvk3RQeZOMjKKqV7EbH9aJ1WFoLjX3Z3lqDNH
 3wp5Fj1qNc0l0Skf8pk0bvbpJVlPrCRi16DU34SLvlLQSE7zWbKygAHOnunm1NofWjfDS9LXXbHxNlnUwaahi3QD8kXHcaPza6BVBfQf1g8h/TPDXcDk5P/K
 xaqPxGwpNHJOSXBpxHzCZLc0mXBHEI9otBbwJ0kZxgCHjq5OcLwbcPlhgKDOFT2+glwxOSUr44NVQ/8jzv1Veg2H9wKHhMGbEiJF92icN8tg88+4mtp+yCBz
 WweXdevP
Subject: Re: [Buildroot] [PATCH v2 3/5] package/hidapi: convert to
 cmake-package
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

Hi Tomas,

> +	-DHIDAPI_WITH_TESTS=OFF \

I checked the 0.15.0 CMakeLists.txt after seeing HIDAPI_WITH_TESTS
marked UNINITIALIZED in the cache. Only Windows exposes that option.
Linux sets it to OFF unconditionally. HIDAPI_BUILD_HIDTEST is a separate
option and was OFF in my build. I'd leave HIDAPI_BUILD_HIDTEST=OFF in
place.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

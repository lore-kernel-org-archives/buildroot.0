Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A9F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P3Nnuf4M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cSAFkpfN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4B22C80C0D;
	Sat, 26 Dec 2026 20:07:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4y4utM-9V9hU; Sat, 26 Dec 2026 20:07:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 923F780892
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315631;
	b=b04W5L05QWZ4/6vPKulHSjIGaVIZtKh9grVNghX4jm31nVF3q5F6FG31M4MwexaZABN1
	 AcVspDjjSkZDfz6paGmxwlyC7ho1+7cP2CPM5FYFCvFRGs5+jCPPnV7OT5aAdpR7linQF
	 flW8DXkZ/0QgBX2wG5Ujv0AFRb+h3bWWYH2yLxqyp9LRuxfcMaWhABvjhxFLLCFLqfW3v
	 GggGluxv28rnDsZa9vFc8jXh/te90BM42l/n65N2QrsJGM8R6f3yN1KQm5BXft2ZX3JQE
	 byQebHo4tmY4frUTJk5MEeiChE+Lp1NW4y4cbgdL7G19NmxYuLBAkSyH+4JhXXtOn2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315631;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	b=FZ/zlvXZltYOpO6T3Qh8sQmftebVqZBxlRdMQi3nlibHZZqX/7GwrCnm28N9rFuxp/cn
	 5fFYDeQKfuVaCARQubVTUgOKh0nk8113Wgp/nanPHDD9PnvpXwRmMiPK89tElyyghr3yu
	 td6wPxFxHSBJFvc7IYsDXmAVn99hluMZI0G6BSMzgCixoXHGQ9ELIFLCHtmpRwkDkb7HM
	 cr/SLTN7QOUqtzbWc5S/ADCnCpo9rZhLM2g1iACiB4gT1+xBxFUYnb+FkPtdAxPihIWlK
	 ST3r4LMKPY2SADwC7v52Cb8Bp4Q6IZDxTeyVw/00XSRSpvm3IU7OlHVMln49uJdCVBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315631;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P3Nnuf4MqQcD9Oj2m7Kie6/MY3/T7M0Be23OLBWkNQ+ZL5RVp8CQsrLoAKL6V9QQi
	 27kqz5yzEHotnzH+TmqPObNUSNHkS+042LPLYzqLXre6gM/TOWgBecxie/cD2gYsy9
	 dCW7iNpm/J8X5FAX+QFO9/s5AxBto4nRDa61d1MGymmSfnDK7VIv68bVcKcEZd6qmu
	 +KC+T7kYEVjdOnZdZ4ckgiMMBGOSDt8We80Gc49W4OtBYCCul6fQLbrJxqNoYEU5hp
	 a3uJsmdnyGKSM574CZabhFSi3xFiXrDoPhXVQe/xn1OVC1DhvoMLBkhqb4WenwNvYJ
	 fC2TpkaWvK8/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 923F780892;
	Sat, 26 Dec 2026 20:07:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EB0143
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 742FA40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YSrozN4SYbKq for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7D9BA40087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=cSAFkpfN
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7D9BA40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:08 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2kx9vAxct6mhY2mxJEsQ; Sat, 26 Dec 2026 21:07:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315628; bh=X5MtYRGRJwTLmLRjy5MJFTeRWjcT/RN5GcbVAu+dtCk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=cSAFkpfN0bBBu32+Y6DW560ls6cbahVyPSgy8X6aR15TpSqUnmI/LEsouEvGbjD9M
 8e8Ul4md8FVBx1ddCzXe4R1lXkQ66hdRxldqex56VLMqd4F+jgehYIGKRDPSbZylhD
 RiQt4icafraXSulEj/+BDdmDLP7zjErApowzJyjW4xsbBx3pclB3tIlN4WRMtyu/ka
 VkwOFBb0tKQ6uAUCMx2sclZyhTtVZ47O+hAS3z68cHaci4ckA1xrmXUetu+IXL+/Bt
 B3UEf5gPJDglw8eE4OEVr61x9dmEHDkZtALf51Vp8TKkIAOai+t12sInSu1j9pUUG1
 HiOJEG8ErBuUw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261124225613.4085109-1-alexander.sverdlin@gmail.com>
References: <20261124225613.4085109-1-alexander.sverdlin@gmail.com>
Message-ID: <179831562807.1338684.14544283641174171057@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOcWQJglXRUU0O2Cq+lxQ0XzI1IgzKQ8KTgauoby4Y6QyQ8gu92mYTtB0XFBS2X6ZWnrJEz49XtscPkt82qQB+xagsW+doI6SV69KKgdx79Z3ZVf0YRL
 ZbJ+4ZLQZ/B4POZ8zFD4J/V41Vy2wdbzwI1M4obk9Vbfj+6Thcx+Nkiy11H9KId1qjQSLrw1/eW5LRMNfmoLewo8KfnQPLusE+ibcKN0VKs7EKh0ytKqAgkB
 0IhxD53tAec+KbRLi4YfYZjHSiozx9nPoxFXINtJzGvmQ2XN0B+b1Pr07PnpOBFX
Subject: Re: [Buildroot] [PATCH v2] boot/syslinux: Don't delete host
 syslinux installer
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

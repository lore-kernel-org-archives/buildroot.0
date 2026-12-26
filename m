Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6717606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dK7NV+45;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QDsgc9Jz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 802B240543;
	Sat, 26 Dec 2026 15:44:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YbaxcXPMZ_ok; Sat, 26 Dec 2026 15:44:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B0ABA40556
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299842;
	b=tWEZhyB6Cbw7Fv+EhR+4k2ow1HLenUzGVkxibhG2TYcuwJvGU0geFLqY35coYOA//zjO
	 UTo9jMRkP8leAWSCfKifOCbnvO43/vKHCrC3LUM7N5aHhcuv3xnCYtjdUGwdVXoZheYxz
	 q62bpThUPIGj6UNzvw+pbGBIlu+yzFtB3XKSCz20KmOWVJQpYkaj3mVjLgXX+C4tcrImb
	 pcpEeJXZ8Iy+XVqE34IiLHFJ3ggy+xTE35lA+KMyDBNrFXSxtXEAsUXIP7rhXlkvUFTHV
	 J4LlH5Kv8c/qICBMBymGhDslkPXrofN+vSirwKqKKNfKmsNUWb4gjLtAcCF9D7BIXrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299842;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=B6o3JcRb8xAETAnJgmp0Ptoz10W1C/yI3l+KTYQVnMY=;
	b=GYV0Vus0UXs56zdACXMSi3tPjlkXCXFbde4aFA+gO3j90p4v+KqMbFaG0cKRGAqNfiPM
	 UHjgFj/TUOxXarI4aUkb5836VuqubA8debgyH5QxjqGxRR3LoyyUsimqnfqSj7J5QQQDM
	 4I/7K694e9em21dDrK2YC2nnXMPt1mqhNIm5itkrQMQ7Z/z4dgxWxkR9cwrS5N2B+2um7
	 og+JAwks8ncwmT3NXvMw195gVuxtMN0q2VvHeoV8tyJBThd2z5B0vezip4MGkgO+Wzb/c
	 Fi625Dot6q5MxbE2AQwGvk+28reUC2lgG6k3YeGehupgTckdAZu+sb71a7xmY6VpclA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299842;
	bh=B6o3JcRb8xAETAnJgmp0Ptoz10W1C/yI3l+KTYQVnMY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dK7NV+45VvRz05kSlbARJn3lO8Gw3K2ccmY1C4m2Ni1JMMjikSdK4nnoIOHkVkYXJ
	 wv/PUhL5Dl6Dy8Wq3h2DSJyIF7wB9a5xthQhW0RlRNiy3n70i9OIgYsYttEE44Igiz
	 ecXtCUXbxEyJUsHaIVR8k8F3sOUWOdMd8zzkeuBnjvAC2LtKWaLBv8fqioH8X11+Ul
	 JDywKbu+43gqkaxIhczQDTr2u/qanfI9LSSumYixJoMgiC5b4c2k6q50TP2rGSm8nt
	 S0W8NhkpQolgHhoY95bYQyVdrvNsRjTCh2pwFeZewfkcY0Jd0fbsWFzXVl0X3ALIaa
	 cKzVIFL9cgHlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0ABA40556;
	Sat, 26 Dec 2026 15:44:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AB02922B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9108580C6E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LYEVPeqfkiQV for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9D4AD80C67
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QDsgc9Jz
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9D4AD80C67
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:58 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTw3x8CJlct6mhTw4xIZdU; Sat, 26 Dec 2026 16:43:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299836; bh=b+FgUWouYTkQGo8F3CJ640S0D62wYIt7QpMhDqcRH+w=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QDsgc9Jza86dSoLTi5VX9wtjHorss5zcaDNWcneB7891FhCLMrxq0C+BtsAjwp7MT
 xcu2OUVutMQRr5GTSxriv8seumVPdp9+jAggjeVt619LLz0bXNp76SE6Pki1sOP+ld
 8MbKewgXngOupgkhisb8o3QoUtlyTgugyY1gPrq4HpQNkk0DyBm5ctywGjOpnZQIqd
 iM4UEXymFO6mZLriGLJIM/NLc6m7Y7LEnyvSzW4NruPPkMh5NPAZWUF/+tnIFMHtFp
 Rj7nu5kfOQkbpEgZOFoRWsK3nkDo1OMQsBhjsfhlcaIMEn+k67me7io/wRpqnOUkA7
 lXNJCVy1/Mdpg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, bernd@kuhls.net, thomas.petazzoni@bootlin.com
In-Reply-To: <20261107225237.2045107-1-yegorslists@googlemail.com>
References: <20261105130004.1462915-1-yegorslists@googlemail.com>
 <20261107225237.2045107-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:43:56 +0100
Message-ID: <179829983611.3125045.12513496846302367091@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfClITR0YdA/GrPE9Zb8hnwmf0pgpQq/28YSCOsmBwvyMTRIUbH0FEOWaMBV9KjdYAwN6+jN99OT25DmUQIM26KLkdYKofLP0WCapNwVRF282JSoc3LTw
 zwk+tie8AQGIgOp4jpRHFMoDN1xFZLwymHMQBLwMAP3BP1BqDaO8bLCmY4LWL2sLxAQXtit4oBkbnd2pmy+vzxPvIJsT4qolL13PPKitTIOKSf+dcnSxK2Tc
 UP65N6hBMZlQxSuHBVcfGWOfFJqzJ59mQuPBGxjJFzIfdn8Um3oi5Uy0Jj8LeSVPmupiBSH810v+ECDvxPs+GGrC3Y6Su0Pqp5cRb87mTfrcLQ02Ahjns0Co
 jZsTrmzF
Subject: Re: [Buildroot] [PATCH v2] package/libcap: fix build with C
 libraries lacking static_assert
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

Hi Yegor,

> ++            #define static_assert _Static_assert

I compiled the fallback in C11 mode with the 1.0.41 version macros and
no static_assert macro. The control failed and the new code compiled. I
also built libcap on glibc and read back an effective capability with
cap_get_flag(). I haven't tried the old ARM toolchain.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

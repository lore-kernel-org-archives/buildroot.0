Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3822D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N8J/Ex0+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OC+jDQW2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 15CA980DAE;
	Sat, 26 Dec 2026 15:45:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dusj7IrcAz3A; Sat, 26 Dec 2026 15:45:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 33C9E80C93
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299938;
	b=UuGT9luvUCDBplIMCsbZrTSwRl9ILu8NNCxCGTbJpZnucRVB8wezIj0nkpa7hQjNjmk3
	 zlYON6jowIAJ69NpHf7RD/uEJ6okjG8QciIgK8a600ar4HeZ40Nmqyymj0HJzSRLgl4n7
	 wk+Hmz0Bf0GNk9/9T+Aaxsk25YdJrRGxqDK3l6GbUipCk8wEiftCrCzkX20sVH2KSKYYW
	 +0/125rulM8Cj+CTWORSm4jyig9gNBVuLDMY70EtodlJXDMdSLhQj4Ay6KPaMn2XIPKYr
	 naS/oQ38U1GDPvWIHlDWaldMByBFFQqkzla2yp41hjpuZy7UvLUUaETK6iXP3T7EP7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=uXrMI3bZYRaa5l9bCwQTZ6qfqkv0hCjFyzUqLfJouWg=;
	b=q+PiMlqFLg93J934VvljCwRePamNYblwBpXgrjlT3qi8hqbEM5rMf0OGSqTCSCzY7PoW
	 J1WA6gxQXn1zEXbYsO2LOMlydcOmyt1jWvV6qfZiS9BVdQlHaSrfT7pAP94boMGYB9u2A
	 YhhbmBdk6JwtsO8Zev8sT/cM2FiTssge/wLT8CisknpZgq2IPn+Hel2gK43Ktw1acv4V0
	 rsd2dNL+eK63+QzUJVXS0EQXZPSnxi6KLEzDROUqXIEE5sgj22F3KwgdCZeRksOxl/1QU
	 n0dZSifYqXERKqDYmhVIPtVCmU1yIe/hz0lqSqRqW5O83vTHiEviMV6X7o/HRm2wo8w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299938;
	bh=uXrMI3bZYRaa5l9bCwQTZ6qfqkv0hCjFyzUqLfJouWg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N8J/Ex0+QRtLT6TCpWKUuUCUaQMKVjGR0NnIpYEo5BGB5957c07YuBE9YNOjusTkn
	 mW5jqPDwYJCYwjsyyD4smrc6GqzARPetIRbzM6+BNHGNNS7hW3RHX0Y9IApJleZ1cr
	 u4DRXeb6sNyGcgWWZ4XNvTfCGcdCIujJT3Uq4o7poBY11afFODDF9uKjP5vUV8j7Bp
	 O121wUGugqwQ4HpfpvYy/8qJbxL+olz2aycUoE0AyKBaXQWBNOnHpnSHsi/k+2q6sQ
	 Nx5rKz3ZzgJtUb6LTsMfMzBRMjYDJEPMEtxaaCNzI11QH+5bvjmCl0roruCoov6zNF
	 sBqMQC69cvntA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33C9E80C93;
	Sat, 26 Dec 2026 15:45:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 436BD22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 28B3360631
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5_PilphAsWvv for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2CF7260628
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OC+jDQW2
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2CF7260628
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:32 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxax8CuMct6mhTxcxIZvf; Sat, 26 Dec 2026 16:45:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299932; bh=tu06+fc3eUlfPnPJKY+WphuvRLVdKyiWlTUAvQTKmZw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OC+jDQW2eRnedNG5NiiL6C1BTmACM+oPQlhgRMyU2YkG8gYBJuqNEEFW9DbyAzr5e
 aFmgz31//IL36ZV3AJZbT9CTp44vnCNKODwa/eYiWFCgtR+P4/w5BSWU/7SO6idhVc
 4VKXFlnNYZ33jUnnKU3YQrDuN81Ed15Pi0TXluVupjNzL4FM+m+IOdx50DQ2KW9zWX
 y0SFyQfhpOaEmTrVDP9Z1Rh5J09LVsRe6vneSUGtdu4XvtEqPS9VBgfZqVV0z+KIf0
 /J/0HdVqBpeu3nMTDYFE1zvrqWd8BQWyi2VkMdHNXwOa/fMAujedMbShhi9ZsvtJTi
 pjCCo76nygA4g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261116124756.2829649-1-yegorslists@googlemail.com>
References: <20261116124756.2829649-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:45:32 +0100
Message-ID: <179829993278.3125045.16549401532614275601@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDlzfdhLzKHyJNdyAmixKl5ISd9SznCwrUXCOrTXGTRCkmgGmPWDyz0SftULV5sBpKxUGy0OAHfk0D2TVo7+zpUnO2cPiqtjx9rXWieNb8upwqn8TRrz
 FZ4+Y4A7PDfb8xR4MqWYFs7X1XoBDFvTgP9MSIAMDVOUWWpvvtX1uCScaYUlAf//HXR+ex7hzSMFC/gIbUyMwFt74B2DWa318mriJgf9VsJNaoTRNvsLydFc
 iib2tPyxAA0RZk/tX9L3RugC2j/8W60EZUxOsw8wag4=
Subject: Re: [Buildroot] [PATCH] package/ltrace: fix build with uClibc-ng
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

> ++#if defined(__powerpc64__) && defined(PPC64_LOCAL_ENTRY_OFFSET)

The guard also skips the adjustment on a PowerPC64 target whose headers
lack PPC64_LOCAL_ENTRY_OFFSET. Does ltrace still find the right entry
point for ELFv2 functions in that case? A non-PowerPC build won't cover
that branch.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

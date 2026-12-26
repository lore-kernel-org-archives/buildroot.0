Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9BE606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cBCdxA3n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Vtm8j9gI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06226406DD;
	Sat, 26 Dec 2026 14:05:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8TrORdOZOya8; Sat, 26 Dec 2026 14:05:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 345724065C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293921;
	b=rr+yxC/Gn7sh0Xtxb685iS1RfEonDWtY9Kawg5Gc0yDVjJQUQcHCtWqdWeIpWEOZZkIK
	 W+oI6et6g6fUvJd97YYGKniyfQcemOas/ejc10KctdldPNLlYKotmxz785MO5+XuehbeU
	 pbkr0XgFCmB16IatiyMo6MPDZFICG5yJ790U+W++VnxbKyxWKQHCllYFRpYH1vek7HyN1
	 14D2MHrI0oDZWxjaDhH+9x0e79ou/yxYoJMYRls3y7/KpwM0VbD5mH0sNoJI1iuHkcGWH
	 wVz8EuzxZ5/NgC0d4HD/Zw1jYxK1GMNbbLtzjHCqzcUbH7sf3dXW+AihzenP46owszA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293921;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5MP2X4HcfCwP0WMCZbrWlcI8kWXQ1kPuNs6Vb+D9hUA=;
	b=dA8PVoHWuociUZAzVxBe/wvdfTyCMyGewmWuvE0pch43h0gNg07tO3FKHn9W35RqpesE
	 j+LfaGWAT+19NIpzda1nfaKDVR35/pCylEU7O8VZKPeXBABvU1ptySY+YxlqZZAV5Tj3D
	 udDhWU8A5cG7JmQBezBea/0c41K2TfAzyh/t9LmMBMqy5pFQB/vwJQdPbJEotaZlDRzWN
	 hKMB3RZ5nUIuWbUsYGSApFxQxyZSUVsx3m3qzrprnYFl/DnmuDDky9Uih6xwa0qjdEyTc
	 OyjpIg1Mw+gUt4bWFb6uHH0IuviJfQ46mk7ANuep2eKzHTwP6y92K0Z6PewoRDO4TiA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293921;
	bh=5MP2X4HcfCwP0WMCZbrWlcI8kWXQ1kPuNs6Vb+D9hUA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cBCdxA3nIf1RPTRwM0U8KQfwq+AbgdYcHZevUtxwFHRAP12EsOMEjVGVDIHUTVCWJ
	 qk4G8Rogghq7HakeVWsQmDHRktpV4IHWYQub8/UUIT2fsidQA7uMiR/dVfvVax2mHb
	 FSTyhXYWz9MZoI/r6oNJTSXE/ITd7BEhpw+Eo5C3Kk8bWZ32uAKj918MwytSSIwKJX
	 +VGI0DTxL/X2udu8fQf2MjWX24vBsjISwrxKO2ESdlPoUcMohaS2tUkGxoyHERlzz5
	 zLj9Tj2oKojaszZjoKp/py653wH9z0nIrcEk1fwYae/XvkINKE4oMSKuBRqawI/Jp+
	 2ILokOQX5b9jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 345724065C;
	Sat, 26 Dec 2026 14:05:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 86B052F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E31F80CB2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 11LL3x8c9ntY for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:05:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CEC7480D60
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Vtm8j9gI
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CEC7480D60
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:17 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSOax7WDQct6mhSObxIJI5; Sat, 26 Dec 2026 15:05:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293917; bh=aJ1by/6Cny0gu9IyhhEh/cYCe0Mkdb+Lg+Ib3AIRl18=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Vtm8j9gImhkod4SkP6JRa8u+c9bwRx9iC1jFicsqo68wXMGjjENY7kEY3Fnl0YQ4y
 NzSFdxgoCSTWB0IgwwIGL7EXYoeKZHoG7JyuTz5uDpx+H57bb90pSORfEW/VYJTBn8
 /Qs1HsV0G26F3Aof0Vs74uCB3jufjCjJ5/R+ULYU3S3F/evSBwtYooErf373FkZ4ib
 75NZOkwmz21RXfsxUxInWilXEsk2Cw3iiNUffE5of99SzSKp8XwVllSpBAVUb4t8B7
 L+CNhwPJJzCvv5eRGCvHHnfc8HpP52x0LZAjUnnsP7xFECIue+TPqlaa8qYEZ04I8W
 mffngkgg0/xUw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261107163414.560896-9-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-9-angelo.compagnucci@gmail.com>
Message-ID: <179829391743.2885404.9402826673080904079@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:05:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfApMi2rC/eKMmA20FDc8fGUqdQpaHsqDUF3Xyvpaeg39jhh+s+VWIhiZ6jijEihVLEzxFBdoC2WWcVYX4rWSATEZgfm+ojTgSqaV12VEPtoPnZEL1Xxq
 JOXDzWzkjn/q6DnNagDyCcLbPOXXZINvHQGFCVN3hsyfxD6mT76NAF5yFOeUkSgzTQJsZFPLJG2+E3ZBRoK3GCQ6OZckzm6oR2KmzcOiu5hMlvlQUCqxygnS
 p7C6ATPTasWa6jghtV/ejtM1toxkglkDzOn8Dbve2jR+sspozQD2OA+HIrtQnvnD
Subject: Re: [Buildroot] [PATCH v4 08/15] package/libselinux: drop the
 unused make environment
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

Hi Angelo,

> -LIBSELINUX_MAKE_ENV += \

The pywrap and install-pywrap commands still get the setuptools
settings through LIBSELINUX_MAKE_OPTS.

Before and after the patch I loaded the target Python 3.15 binding and
called selinux.is_selinux_enabled(). I checked /proc/self/maps
to make sure it loaded libselinux.so.1 from the target directory.
This was an x86-64 userspace check inside the CI container.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

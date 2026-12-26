Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4503D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vfgdu/br;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VLQT8sF9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2337080D01;
	Sat, 26 Dec 2026 15:45:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wPaDGkX4RAKH; Sat, 26 Dec 2026 15:45:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 66B1C80CE0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299910;
	b=LoQ1ORYmwjIw5UqBJql1L0N09NcYM2z/MItuzutyCOXirlQWMHHrrXObSgsFNHukmz6g
	 GKYeKFbWTCJLgm6m5bGhZbs3oSssbMD58bGpWFQ+aR4h4TUbUxVN/EmofZ2kWs+KlZXbK
	 GmW0nVoGma6mlPxh3v/O35BEHs3rN5HnsBdDAbm5bgN5bZok98LPojjAGwN4qIimZo/bS
	 NdRfV0nGtValYKvPRnGXRhgJ+7sYPYzpd9IoaTBKkLhgtRDv5ac7UWTRZa9VW4phOb2/h
	 jEYC0x7L8CJ3We8cME6Hm0+/cfPW+YCdOcGQYbKG9g21cq5bQuvTY7Eibw2QNYTvUYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299910;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ui/ifauP339VFCdTbTwERTpNRjIYNKik9xW3CTYVVeY=;
	b=GiFtqlND9H8fG9QM2WSe45jOKmqhmuZKg6plWzvhaiV8jOlFRYAp7g5Huug7rB3EVYPK
	 sXA1tI9OTEAo3nUAYF+3Knzt7w6QuWVMghGhWcRcz5jWTQklIds7aW6BzQoz+BKhlm9M+
	 9tyDZhI85XE7Vb7pdcbBIDHMRMbC6XF8bdtOiZHpQJzkn+Lr3YmtHvlzxsfifQokLpKXb
	 YgLdMNHFxsCZvXt960mznicQ5wTFVHm4MShCxIJ0rO0E1dlNF2xIWHry3nQOKzglIWN/G
	 OsX7ToqnB9UqsvSBf2peh7aLPE78pw1s5EaA+pHwbmwH20uqJbu9BkttPlp2Hr/aFTQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299910;
	bh=ui/ifauP339VFCdTbTwERTpNRjIYNKik9xW3CTYVVeY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vfgdu/brXH55yCAA75HHTNNXsuVkF5/pie9LUa7242uQl4e8RKajKtUgjcGfvyu+F
	 gXTJRaNYmH0FPKn/NoIctVzeDmgaM9EoM39LrNNVpPc4ydz5E15LbPWz9Roa0eWNpH
	 kRVm5qwnSKQOyNoiATU5H3U8y52chTLCLQ6RcxHfbLwjam4KFusdhuZQx9Ix0U/YZj
	 H9UU60ljdR/QMH6ghbIn88+iYT/StgHM3iZNBSPpNa/9DrPD1eig/HakIfXPLG0pOY
	 M0GgVyWgAxQ1l23f5NQlVXqf2hPe6dFEQWXVmQmxgUXCjzSQreuSztWj9lYboX6NWp
	 sVDj4sgJMRgsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66B1C80CE0;
	Sat, 26 Dec 2026 15:45:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 508DB75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4E4A760616
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rKkD6c8iam3H for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 702A1605FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=VLQT8sF9
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 702A1605FD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxCx8CkUct6mhTxDxIZpl; Sat, 26 Dec 2026 16:45:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299907; bh=PtwrWAPrYE++rPROrC+qMDwxgYbnCWynJsaW01pmm6Q=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=VLQT8sF9BpRPgT3RZyCntyipcGZ8AOBezBPiDcn2/PLpyfcN9B1zUMLZl4CXgXlyy
 DodEJMwdvlTWcwk3/pfzpQIyw7ZPAvKF0khOeeFjUeExnVj/SRSiXBF+fdO4Oy1NeT
 2sW7SCq0moFKOtkjoYN4P+kd8ikUpN6qjbMsqFDGGsbxzqPk8cWUwrmr7mPIfzs2w5
 upWph9C2FJim0po4HYWt7SHV9hVCsLDSBvhv2baiOjMsGG2UJkev8yQ7w8FgMf1JXk
 dGKF26A+O2XQGtVxdlQxPiAr/JRZqN5mKJikWYAQ5Gndpa2N8LwzUF/A4binD/yv8z
 FiHlbxzFUCcKA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: tomas.mudrunka@gmail.com
Cc: buildroot@buildroot.org, aperez@igalia.com, thomas.petazzoni@bootlin.com
In-Reply-To: <20261113145201.2357363-2-tomas.mudrunka@gmail.com>
References: <20260324130037.1411867-1-tomas.mudrunka@gmail.com>
 <20261113145201.2357363-1-tomas.mudrunka@gmail.com>
 <20261113145201.2357363-2-tomas.mudrunka@gmail.com>
Date: Sat, 26 Dec 2026 16:45:07 +0100
Message-ID: <179829990704.3125045.721001074870548226@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfO8PT7Cykx+5BoojE8+DFtLblJIy5nQMnRkf2Lxfc80TtGuGzdzLZT4zXJmDI2NlCHZkgjLjnm0tUg25ZQs3m6LbTb2qLc4NvovkgLKTmX6IgyqoWuD7
 u5yE+fMdVLxc57szBH7wuf90w7BY9AKegphJZFF350l+2GSK9mOBTxbQHUXGzob8BwdJE3Rr/3FFoUBApmrja5xDRlrTPr5QvPtnEbN0uvGpOLykSLGiyQOV
 C7KtDeWpKGkJQxZvjv0QBLgRcBM0H0CagHbh9OSWv1AqPNT+MBiQzMo5Hq+3gujuOlf+CvUw2KFsV8TWCQAAnmZcJRhAEt3GslQqY2C/nPbGPRSCMa189O15
 9zIDLNNc
Subject: Re: [Buildroot] [PATCH v2 1/5] package/libmanette: select libgudev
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

Hi Tomas,

> +	select BR2_PACKAGE_LIBGUDEV

I checked the end of the series with eudev and libmanette selected. Both
libgudev and the hidraw backend stayed enabled. Keeping this change
first matters because the next patch removes the indirect selection
through hidapi.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

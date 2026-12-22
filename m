Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C94606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gVjBejsR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GAG2Hu0S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A13060AD7;
	Tue, 22 Dec 2026 18:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bXdFNDHP88cM; Tue, 22 Dec 2026 18:54:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DDA3C60AC1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965695;
	b=TbAVIJOX44EmiUaj+rm7bVWN5k2rxYnpND8mfwwjoHLKXdaxcDDmXVE1ChZ98AcfVWps
	 nCt83VyaRlHqKWF0rdmmWZilQyb0dkfrey2/FM6EZF7z1y3iR8Ioy2z4hK5MsmbpwHGs9
	 NGJHibwcf1F/EibJCvNWIiDXQtiCEhKiSIBWdy7NqA1mnr2ozTdRjV6dgCBXD1VK8XUns
	 oyWeJ8hTtzkIAtCNPfcCPbFa7VtvXMm2ZN7B1q56YRpNVcTDwlI5wEXMRGkbGTEpoSu7t
	 wjpmnRJWrx7SEFmfNfuKPBFgGf75ftgRGwSWqc2n48WIzNnUoN3dgSl5gq0q4ydcubQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dNfNAvCMfEyFfHsfgS01wjia+mjb64nCg7ZRZv2ofD4=;
	b=OoiEdy2HN08Sszk4BjXVZ17kEgpwxGIVXeZ2PcT+Vz4jr9OLgWdNXMDK5J2RA1kIuzdw
	 fcGtsBIYfgRerqvBLD9/20SqgUGHC5tsTW6tkRJp0hrQsC7rnlA/Tctzl9TdAh65XXaQ2
	 l0XxpgPC3RG8YmQQMdPGgiTkGBclTX7npEZM87Q3InJGrxRRWHojZMNcGNd2BfY8Eymas
	 +YtBctqJgnNbWJsMepTZ0cR4rlT5uRo2cVbJMVD2SxR4jmuqsQKINzitNFq7T8W5phIrq
	 DEBF4oVaKQSXIXUuMDg3vyB1lCZFMDOHaeWe3hFq+ejte0ENGfjCBk3DZXwdThl5R4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965694;
	bh=dNfNAvCMfEyFfHsfgS01wjia+mjb64nCg7ZRZv2ofD4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gVjBejsRFPHKeU1jsXM4uM/jrnGQh96NqIOeiy8cm/iP5seKTFzMA0DTobIFF1paP
	 lyYdBAJrDoeHoSgNUhYlhSdbfaAGQ5XdWDA/4raxiH7jYFgnjJlchs5dMhOJb78HS8
	 kfod5pcD1Wr/7FDP1UVnUXRu9b6p7RN5kyr0ff3ngto0Vrq59QEwXiJNqhBBBdn6Wk
	 9UDK9wBouxqrrA19PlDFvn1M3QH9gKKyR5OdAsfRuw9y2JkXv0zsurs60kE0uAhuv0
	 cnPtyC4FiqAk6uP1vmXlABZOlyMiZNGcBKSYiHa4aVr/d0O6uEVx/e2CX1zPfJONrs
	 fmIZib6ur8nPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DDA3C60AC1;
	Tue, 22 Dec 2026 18:54:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CF963B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5E92480E9C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kq2zNksBItSh for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5CB1A80E9B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=GAG2Hu0S
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5CB1A80E9B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:52 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50dxAekw83fQg50dxTaox; Tue, 22 Dec 2026 19:54:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965692; bh=3TkCeKIFy0rzux4wQobIGcCWW9BJHWEgqVRXCOM4EMs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=GAG2Hu0SZsAVNdleS6Wc4LGV8WXmQHGNnI7sEe0gz/teW++4h9P9p7knb99BcoOW0
 MRMm7ZkSu9v/wxhUPhjPQGcccIHeAfFMKzxCznDWtYlI/Sc+Epj8hX3DQo1zC68ef+
 47oelwvtZQiMi/dBx2JLEvZn1GPKV8FrZhSszCHskFlGilOu6OVShDfRmjB+fSYi9P
 jYqJon/UW+27mU2zcb+b49BVknet2Rbhw/sccmmjyQ10u0IxWsKMvBtKa/1T4uCLSj
 GF6vZMysNbgnC04N4+XHgt+Jw7gBGcxryGXL8nTPBftUwiBRpR8oMzxWgqZgoRWqgH
 HhHuUeL4JODhQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:51 +0100
Message-ID: <179796563122.3605261.5850715667793447459@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260308182009.38009-2-chakrabortyshubham66@gmail.com>
References: <20260308182009.38009-1-chakrabortyshubham66@gmail.com>
 <20260308182009.38009-2-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfO2yILoFoHvEtJTRArOxnunMSvJwvSG2E1HSpZUabK4bhg4shN+cSfspW0ENClLovNMJYEcTHZ76K8G5QL8PqWtXEEGgKT0H4HXSNwwXawOz9mJAatfC
 2GEbmLmEcDWT4mEQxgcaMP/b+562xjnrZTWSLgrDIUFsUW4RypVsn3K1ufIwxUVWwPfHuGaK7Ije4GrWwgm5T+6lQ5I3wn0YoefO280Bc1TM3faI4+ZGAsst
 QepI/ENvXPMVuEOiwi6EQgPpoUXrgDjYaTxEr+RQwsc=
Subject: Re: [Buildroot] [PATCH 2/2] DEVELOPERS: add Shubham Chakraborty for
 ccrypt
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> +N:	Shubham Chakraborty <chakrabortyshubham66@gmail.com>
> +F:	package/ccrypt/

Your entry is already in DEVELOPERS on master. Could you rebase and add
just the F: line between package/ccache/ and package/dos2unix/? I tried
that locally and utils/get-developers -f package/ccrypt/ccrypt.mk
returned your address.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

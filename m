Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035ED606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Yax3Cx9a;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XWxOwd9C
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C54D480F2D;
	Tue, 22 Dec 2026 18:54:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rOa7Okp5YIL; Tue, 22 Dec 2026 18:54:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 165D680F1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965652;
	b=tfjFZKKjeh93NaxwEwFWVkdEBEunJh2swI4k8/5W7yomFtxXq7JhTD47g4/EfUdwYNvo
	 oeBlCJ02DD3StHlRYXyy64jtEWkO9WHsJe8euYBTsiDci8z6SklbS1KAKL+4hG1tVHOUg
	 YAa5j7yuSuLFgPeMl7eiUEpi23Hv6HdWSyWliSjZlxtyrhXWOFLU4psHX3dtVc32DKuAx
	 jOoJt6At8fCFTpMdMgt7RKrwSFehavx3+zl3gctWEFegNfBSTeko9rnbHRnX5oTUXpmOy
	 dLYh4Dfc/wPNhVUPcQcdnpPmvZLZjDKyTPx22L+DfgMEWsa/ahr/U4ru+L2jV60J+uQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965652;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=frmDLup7nrijtI3bwdZf/bMpSnrJDh51BHYOhnyDyko=;
	b=Yx1//7/YnByr4t4tvrEBQGBAX9S7N890V0rUpzDdNLw1r/APMlAWRg+C8Ogr7waf7gb1
	 FPGyBYlenacvTtxqrvIpJblw+0Zyq3JZiQunJ3rfZik89mxkai3PVNVQF0zk0tce8KETl
	 zLBejXeFiNkJyw4+FB/EKWR84rSewC9RtyCrxVmBntEC9EH9QPtItrefTOnwjzAvVQR2i
	 Ow1oHvaTDdk2sGv9z0s/vJGki5nCkvbbVUbsdJojkzebla1fh+o7KdzQLhhh7DhfCQevp
	 DY53+XG8RnRC32OWJzEFD2lO4yduH8b8l+qKj2JSXHkonXQHDi3feAXLy7oKTJpYSCA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965652;
	bh=frmDLup7nrijtI3bwdZf/bMpSnrJDh51BHYOhnyDyko=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Yax3Cx9a76R1RVeJKn3mMsRgqneWE3Z4JE70YdLGauejoa+i7j0jPhhe2j+Ha/YgL
	 k2SkH7O8378dLmXNecvXsgAzxURoRiKk9GFkIsMHmq2MdFCWtvtzF37OLEL+TtJEbP
	 7UrD6EpxwJB8w72G2TsHe0Wm8QRcj/7LD0LAGCJZtz2/VLzBLWM1cYDRSSS0hLIAlR
	 2xql7FvqMFJ5NPcXBDdB5zDJDG+yjuyuJjt0SruNWDDveQyoE5kknDVBVdHYENH/nE
	 Wok0PO8EqmuIc5UksrbAaNAsTni6ZNrBxda/3GtovlvyNSpGQ/GxUsHGJ8/U/P3ZTx
	 ds04xDncIc3pQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 165D680F1C;
	Tue, 22 Dec 2026 18:54:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 40E61352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 32BC6401E0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UKzaqDmA8WWQ for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C9ED640198
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XWxOwd9C
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C9ED640198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:07 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4zsxAePO83fQg4zsxTahB; Tue, 22 Dec 2026 19:54:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965644; bh=zMgMQ5UJoDKVXv3Bdp9v9PztoNLBNC+S/Vdw88Kycvk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XWxOwd9CZf4hjKK7E3vIo/vSNuqtAL/V0PmV15/FhbUbP0OxHT+Jk6iM+fOHnROaa
 Hl8sA1rLtc4U9OQIEClOAiUuYSkEPe7RsGOArt0YDCQsL9/5O9UnvgffmZvwX4L1y6
 N1hx3PNR8nRemyj10X6kNDWOcyQe13cA6WeUDP7UlDwecdFzQ13T1ehRc4X6Fp3YCU
 xSdauKAcSXjw29IqGeTaLip1WctsvPRQnvtCdE6ot9hIZcHB8Up42k7QAr1Qe6w/Bi
 XZEkscfYSx+bCE+xpA1fUUi/5076znrXySlfMWkdxmkhQrRoNrH1SHoZmI7v6TVNMm
 hnaUKpatbJihQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: francois.perrad@gadz.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:04 +0100
Message-ID: <179796563061.3605261.9679639210499272933@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260116110529.809038-1-francois.perrad@gadz.org>
References: <20260116110529.809038-1-francois.perrad@gadz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCcHubhvEjcxdyybgILypJBG9XUbAup8VHhAm63BucCSmDCWYefIIIKOVzqHZ73TFnVRVBQzZVnJj+uvzKSHxD6gRpfzo+jQR0yPypykI1RtxotrY/lz
 0hKNFAkNwwf02hGsu5s177mcYoG3I8nHQMIMdqKcTz7Dysq3Uvul08/JAaW+hKCXE7Be85j/CzcNpvevlzyTKnchr5nL/U2oVlOz8L2KrNFf43RdqoaXmnwV
 +UO7qoPkBuBoqrYUm0s78uwtl4nSmhSgUikEpwxZGi0=
Subject: Re: [Buildroot] [PATCH] package/lua-lsdbus: bump to version
 6f80930248110927d1f898966544eec202ea3550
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francois,

> +LUA_LSDBUS_VERSION = 6f80930248110927d1f898966544eec202ea3550

Master has moved to 0.9.0 in 9c76a48cab. I compared the proposed
revision with the upstream 0.9.0 tag. The tag is 29 commits ahead and
includes this commit. Could we mark this superseded?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

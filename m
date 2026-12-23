Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C28606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B/l9y9Yj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SMTnJRyQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EA07810D0;
	Wed, 23 Dec 2026 22:58:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vWQaWqTpd5_B; Wed, 23 Dec 2026 22:58:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6FF8180E0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066689;
	b=h/+x9sOTQds/kLDvY1njcAeE1Vq1AEn5E0mmuQI0M1XYJwn7+3ASdrqdWkujXGoG/TLE
	 xd2VU2vt3scLOhsL+M0rqtkt5/Yq6gYF1JGr4syp6Ea9VGlv8van3YBfNMoMFideURPrj
	 VrB5NBzHBod9hB7v5ACX9T9W7QyZMU0FhhcmM7tfJvQx0igdm4VW0YcoLxGnP8xMEtbo2
	 gicvn/KP9iGA/o3/HcaP6p6Ocnt9sQwOoX34m8+gVz5qbVfJYVuPckdRRJb5EvCIvgjI0
	 HnHyttfy1C6OnmHqMcKtpmsgEZUGtoKQytnRa3yhdk5fLlli1XT0n69nPBmZh1Lcu0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066689;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=A/0wMgMS72x4kAnLx2lIt8hX+zGheBDzI97wP9Tyt/g=;
	b=Cf2WFYa7BCNaBnieOxgmi5oT7NROkg2dYBSQuviy2YnwomdBq/6gYmQSOPaaRRVxdOS7
	 M91/6Wfa7QMIKYMUAHX5sVnugagyWrksglZXAzurDNzegeGMlsy/oENvb7gV1j9YQy9PO
	 0fQhyESrGxk3A4+FzVMvtA6CBLEI8T7O5T+NVaEB4WdF42hU2XdsTH726Zc8xRt016j4k
	 MdgqaKU2uWR7gOfugMCFsck8qOI8tE6olvocIBC6oVyYLekTn30FC/N5Oc8skuAidIXLn
	 LzLidmuK0Nk7XMJJKMFsvzCjRhTvVT/Zs5HF+lr+AezsCipwjTBeN4/B3Sl9wV7Vj9g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066689;
	bh=A/0wMgMS72x4kAnLx2lIt8hX+zGheBDzI97wP9Tyt/g=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B/l9y9YjRy2j+M8FyPFFn3/BAUzSp8wotI5Oxyk1LTl4Z/btuD6eo1SgerGPwXnIe
	 IVToKVhPC5vni5H9XkpGYM21tWXkIxr4mBnxTT1Ez/kvFkPIDL9VXu8u3hXcNxGOYn
	 j+xrjpAz5loH48hKhQpbpBy7nwwKOzs2ZVz4M5vgnKdtaAhZ+2AUBYEvZDONowqklP
	 iIg17jwoWF/TBJAEkkYqt08OpIxGS3UhxTKJV09fBO9IbdGpGhGA2y7JEmd4pTuCKr
	 j3R9XXpVNAvSnrfWM6zQd0gZFxxBbOjxYjx2UbysOUE8i7vFJLZ5gHf6oZtOaZffAu
	 4EVBbcFMj18aA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FF8180E0F;
	Wed, 23 Dec 2026 22:58:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 317C62A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 231A340BAB
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UgPhNWowAxEx for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 478BC40BEF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=SMTnJRyQ
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 478BC40BEF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:02 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHUxShgLFSE1gVHVxPwam; Wed, 23 Dec 2026 23:58:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066681; bh=LP8HXmU+CQNZLJH7y03Ll8e3mAIKY3gz/LUIiUeCWcw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=SMTnJRyQD651/BFAGdKPt+FHSA//Qo1IpmOxRQTLlCthp6Zi3aw4spEEw+5rl7xlR
 t2v4OU64XCzd9TDbWikcow03qV5Q9LP07mSA78Nxn+Af+uBC4fWAPkI/6fAk3nTkeH
 Kxu6QA409rbtmBXkETf4wB4KlZjFH/USVqlX5EZ1GeMDd32p4zWvCjbG6ZDGtRA9RE
 5/QREt8vR01f5eFZ+RVJAeqF5Zvltl8Z7LbzwRxpH6cbN5ykZZJh31oomHSG0u3bM2
 QGF9w/jKMNt8eNsL95Sox37ACKnhgXogqpIWmtChsaqvucw9tg2Gcg0z/+rflpvyM0
 5lUikf/u49+aA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <6e381e96c2b798f987305ff8e81bbfb2733c1df8.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <6e381e96c2b798f987305ff8e81bbfb2733c1df8.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806668186.962175.8143989777782892588@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGi5up54q6szGIdyAQx2AccjioRLHn8GHO9e1HdRowWxNuS188ZLmBbr2Clv7IEHypoYnjk0ZwooWuyFLJReHRGfTQYem3TeBYqx3EMjptQS0AIPZ5ll
 ajCdybU2lK6VMucVUxxb1HLwm2RRiYRJa1yUOo8X/6QF2sCXvqwU/geXd9/dsryPO4OQsjL7SxDhA/z5x6i7VqxJNM4AKz8x9CsitcEkHJTdf0UK+CrFepCl
 exoRn1HJ12TRe5nA1Gy7ab4vzRcgFfcRfkJmI+8yUUM=
Subject: Re: [Buildroot] [PATCH 29/29 v2] package/fx2lafw: new package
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +FX2LAFW_DEPENDENCIES = host-sdcc

I built this with the SDCC series applied. The source hash matched and
the package installed 15 .fw files in the target tree. I did not test
them on hardware.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5541C606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LcLlrwiw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SzYGfvWu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 32A2B60AAA;
	Tue, 22 Dec 2026 18:39:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id weRkwlSRu2P2; Tue, 22 Dec 2026 18:39:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5A57F60A9C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964750;
	b=FYhvXBUYatjL+HzG509PswmJ+bBvQ3meinbjPLOtpwaqEAkD5O/v006j3BskIbbvm7PJ
	 ztXAcrYBi25Sa3cyVF5RFoZ/GOmj1u1RrZI2dmDM8yvAVL+2HdjTnhoS5wABjh2sYnJt2
	 6QVAXwKqMMWOouJ5TFWctiXxX+l7+16QjySuRjk/WDXLJPoBAwV+ABc/LYHdt871v28VY
	 c6UdPoeowtUpDq6DhHQjF37+zKvGNBY7BL6Cg1B80Ha4eKAzmHpMhOp9XbOmqD3XR0sxO
	 Xkdwam9eLJFvq+IniIZjwgwhtxZb5L3cmD6Zu0kcaQ0flArOW6CKiX3VzdBWsxbvBZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ckZ1/hIy2Vwj/oxRpa2Ea/qZioHd3h/g21WjDlwbOsg=;
	b=UoYRAG4UcZv8p24AvDZ0Mg3dc+/3f8Bh5ipFk0Km4vLyVULGSdcEUP1WQ0N04s2IBTVt
	 qpUbN8mU2wPlyqWvGvnaLXDGYPzUbH1ifHPved+e9bNqBgiEvVqqiQF+kWXMICR93/V5b
	 q+ALNP+jndqrENKBohOmpCAaD0x+A1xFBe8q15wm3xC9DwHggjSbKo1q8iv8w6vJOemQJ
	 c5OPmESxnUTFYVE/1HTn+O2pgTR5oZXXPjU74pA/i46I3QXxIpEn/+s3EXtmd51vwSOXg
	 ouW0weyqo5qAcZ2zmVnCyNulAqKK9sVEpBOi+q3S69DwgFAy9w5B0804dIM8KOem4jg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964750;
	bh=ckZ1/hIy2Vwj/oxRpa2Ea/qZioHd3h/g21WjDlwbOsg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LcLlrwiwp4WLrtXJTm0UfbsEk0Skp4nK486BFy+uOXnQQK/WK39oZinOUu8rYYliW
	 gUdXMaGbGFB7WxQNAnnMTA0vRSTqb3JKGpXKjDasJEAN2w7ZUQrqk4nWHqXCTtzBfw
	 66CnUoHkqZpZX1NIOJtJZK7PNzntCS9hSWYRIg+XowVdoQjuGJrlD+ZoHvXcL34TvY
	 Xi7LJlRb2ZdGjW1Hnth6BsR6hNl5FHXTRfM3OUDW4JNNAGkX28ebyO2lh5rKfiErAp
	 FinjEgc95Je+e1+L3tqXwWdBeSc5peXR1yU+LXCcmBBBdsaDKl5GaU+Qs6aMXeDI6i
	 CS0hh8qUQmfOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A57F60A9C;
	Tue, 22 Dec 2026 18:39:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 57F76105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3D8E940198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oRH7X7WQ-Hi5 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:39:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4A9D440098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=SzYGfvWu
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4A9D440098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:08 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4lPxAW3S83fQg4lPxTXFf; Tue, 22 Dec 2026 19:39:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964748; bh=7p9OYz11Brk7M/5w6wLon1yWxgXb7O5aanouM0pC6UI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=SzYGfvWuGS9Wq7RV4L8x/SVlyaGy/7zEFhdLbRw0Y/5Z2MQTVpQkEgRKKHz9ChtGm
 WwbeXneu6UDFy7lHGgV6Ut+bAd2/ktQM3uxSgAK04j883XcKcInyKyDaZQyp2s3wt7
 q8SexVt0Ek4zy2JnLTWMlJ5Tg30eZlIGP+EVlqjybxE+T/GKLR9j5H/ndon8KU9urQ
 +SwRp7LSHYUnfoN5wGG2xGbpsdDueNlKtPfUes9CTHmTg9ky/pDI8ALPMqqBs8vz+T
 dHXK1DTtdEcdOz07Ma/t9RCnVFg8LVr7XYT5eFjKLJY/QEOSKT14PlfeNb3GMBZuIy
 8tylXWIvGDWQw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: flaviu.nistor@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:39:07 +0100
Message-ID: <179796467240.2252777.15273460478134153010@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260409154323.6842-2-flaviu.nistor@gmail.com>
References: <20260409154323.6842-1-flaviu.nistor@gmail.com>
 <20260409154323.6842-2-flaviu.nistor@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPkrppHylGPKY8JGGP5aPzPtZx5r+zkWzwnUQdk0sWWfPiET9jFgHrW0Fe9AOsxRfnYvgu6dT0qDnpkQzqmT0+17XpEPWUytik9E6/IOKfDS/bH+0RlE
 DDuvNlEWUVQLk3pjTjOoHFEhr4MeQC3SjLqBB9QS3eC22Q1UnvpjW2WjpUVHXFsYbKLol57L1XKlrJsQ4sXXfe0jQhgOf3kkTSojfxWyzVihs1omT7YHZ2l0
 ujupAbQcrLGnXvnBAi3DsEg1J2lRrAsS1ou3n5Izl/0=
Subject: Re: [Buildroot] [PATCH v2 1/1] utils/scanpypi: workaround for pypi
 project names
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

Hi Flaviu,

> +        buildroot_package_folder = os.path.join('package', self.buildroot_name)

I tried this with a mocked PyPI endpoint. From the Buildroot root,
smmap2 correctly resolved to smmap. From another working directory with
the same python-smmap2.mk under the directory passed to -o, it still
queried smmap2.

> +        mk_file = os.path.join(buildroot_package_folder, self.buildroot_name + '.mk')

Could you use os.path.join(self.pkg_dir, self.buildroot_name + '.mk')
here? The constructor already takes the output directory into account. A
regression test covering both locations would be useful.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

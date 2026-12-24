Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA65D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZLdpNy+J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ndw2XXT+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 920C040B77;
	Thu, 24 Dec 2026 00:04:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kB10zatKNZor; Thu, 24 Dec 2026 00:04:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B233640B87
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070641;
	b=JmVAWWc/e0nXirliK0QofSKB7I0ahIpnHJC7waL1WsQ0Pu5W9HjvGS21AQonxaaJmP+S
	 F4NTLoJVNFpM3WMFyUwp/oH3kXq5EKVijNSQtM80a9cRHr/lk1S2bWWmKUWi/8Bi6gLe/
	 BpV/aL3mwcYDIBEzWjRDzIwwyLMzhstq/dWylzq7Z+QNVa1kl8tBZ/4lCEmu8u8wZlM5r
	 Rmz/xRRlCTDzRKqzpI5adIky27OXAyTd8SpTNv1gwFayUPQA4khJ9I4TWdJMR4xBC3dC/
	 /5ziPp052K4E31Yba487ljT2exipuOI9d7ZyWDcgQ2J6SHoAwblZOaZ3vgq6MZla0JA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=KjQX44G1p9U7C0BSKCP9Lq7JP2R0QfEA4bk+WeSzMm8=;
	b=GSGL/dwzmPfjfM9b93XaO3sACW72Wnl91K+nV1Ebgv5vb44TfhMdMgScrmx0BLgBRgFK
	 zGwCltDG6qfdoA+wGIG9M/brX5/074A/xFi9coWmSx0f2Vsh/v493Y/6Nhq2MSCPuBJna
	 au7RgY+QAWtfzo0Kq1u4TG2RGQYffhQ3I+jP/vnBa+Znj6OKOaGwqKE9eGfc33J8VAnDH
	 q4+kbY0Ro8CU6iF/rNUGaCyD7ceTEtH84tSQNrUz3yCrikdeOMJ2+/BGh7+jueMi9kYml
	 GHODwmdZfsGe3z9DsQRKnQutmZ+F8XDvnyaUb3n/To+NH8mBJY/nG7vi4RNgCcFjXqw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070641;
	bh=KjQX44G1p9U7C0BSKCP9Lq7JP2R0QfEA4bk+WeSzMm8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZLdpNy+JFhV5WiSZH7SqQJkKjbvKdNXCzJ7pz8inTWEeJ7qEsDnur6COKeeHoeaXJ
	 GN0zC8bYTgcAR0cQUBx2Ox2a1uT5HuVKhZwX6HBhrr4Z83syHM8lYzJFpvaGQGQZnm
	 mcvVMQFEIGD0/jEv+8kgFDfXwm3LayEQjUg52ZQ4gaFFgxr30gJI2yqq3mZaA0WWeE
	 8tH/aqLYAL/Azy2YlmaDPpabcafsqP99fh06hMHtdK6yhZ1YOe4unGiEwfA9B/oHsY
	 DUtwYW0ad5dE2d5nutOYpRnGAi/Lkrrd/ocg5N4r7op+emx/Ww8pmer0PKQ4gvX2zp
	 N4dpQIyrNGjyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B233640B87;
	Thu, 24 Dec 2026 00:04:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BB332A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8222D80FB3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ius920fCHmBG for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A5DFA80FB2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Ndw2XXT+
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A5DFA80FB2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:51 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJBxT939FSE1gWJCxQ8ZZ; Thu, 24 Dec 2026 01:03:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070630; bh=USfXpx3PYL1zXQHzzWwbl4vfrxDsoFjeqREsqRb+wLU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Ndw2XXT+OYx+MP6QTey8D2k5sWMHYMz2P004xbYUx6NolfKY68VftdPXF9i0grDgC
 y3Puc+EBPxjbQwQkU5V3shL31cNpbrfJz8dk2zVAHKoBFX/5lxw8z0gW41lhlSbNHt
 ey2BF0yAUDRdMShsq+Pw//fCvLaxLhB/esfGplVOtz/8w1VjCW8GbEjZLokY9Fcaby
 jTNYTqseDdjlPElMV5Lnvl/RwnBuWHYQSf7Ok1bu1zsk5LLKhiTDqzJK0HFsI+NfIi
 iRXGGNd/DehtmAfbpOjNdzkfXNrxq8KZEnHFxMAYFvAErSUGvBrJcSen7zHc8WMia5
 Fx/LDX1O/IJKA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alexis =?utf-8?q?Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20251016-openscap-v3-5-d7b28e958f5f@bootlin.com>
References: <20251016-openscap-v3-0-d7b28e958f5f@bootlin.com>
 <20251016-openscap-v3-5-d7b28e958f5f@bootlin.com>
Message-ID: <179807063019.901642.11229325160111342842@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:03:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIGBtqasR842ICHrLLHKno7OxsSUenHYHECdTaIVZGOhrj5ZB/iHFMYW8t3mlXSeBmpRUM14O/bA4sWXpqC2eSOUByLmmje89UXf33mj0WwPsZXwThXL
 FuxrJLMk52QotuF/CdzZqJytBNo4KktF2DLdkBPV7Aw8e/xT6oaHTzBmLTxOvF8aKo43YIdJoDHigl/2eNbWmMkkcJ7Jjk76v2FPG8ELTpVebfHmHn3K/yoq
 3FF4ipbDZ9mLDYHR1KsQzTR6fpPKejMyprTLkfBBo00=
Subject: Re: [Buildroot] [PATCH v3 5/5] support/testing: add runtime testing
 for compliance-as-code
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

Hi Alexis,

> +        # Check that oscap can parse the generated datastream
> +        self.assertRunOk(
> +                "oscap info /etc/openscap/ssg-debian12-ds.xml", timeout=10)

I ran TestComplianceAsCode on master with the DEVELOPERS entry rebased.
The first run failed during the package build in 4/5. After applying
upstream commit 12f2503c5148 to ComplianceAsCode, I reran the same test
without modifying the Python test case. In ARMv5 QEMU, oscap info
identified the Debian 12 XML as a Source Data Stream and returned 0.
These tags apply to the test patch.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

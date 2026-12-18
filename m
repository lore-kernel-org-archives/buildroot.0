Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27522606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 20:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Mu/ekO/l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=G+zSs9aa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7A2A6102D;
	Fri, 18 Dec 2026 20:48:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JB01N-kLAJe6; Fri, 18 Dec 2026 20:48:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2571560AC8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797626913;
	b=dBMy7DynizB5VVaFpXu9La8EJah0iSzNlgZys1OMpLIV8LGfYF16doBhblCwGIZZzIyD
	 LxSSwywW/+tzKtECItmj66nXCd7Y8RC5UYr+D8cZwHkYhEXXz42vupfq/EuBl4IyKGniA
	 viIcerYsq3sK7wHJqeeavYnaV1JspSRmUbwfQpXjh/4A+wGE2f8RmfTsBbbPjKCofLeX4
	 vuaVPm67BTAs2kCgDmwAEk2NC27zfJUXEU54fesQDGSkq7EOUTaLdmV6vGgoxzhbzZQK3
	 UmVxcX/J8ZvDs+W4tDtTzpJbqWMmQYXWp99WKw858IiGEbC61usAKKRR25jZRp1lFsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797626913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=R1kgHnyVWHwi7PvDXtwS4TRS1G3xp+lDc2Gy0yH5nPU=;
	b=dwR84D/huacbstNw3jWXNhBmv+pmqSWP6VCScviQOauTtb6Xx0Vj+AavyBGMu6gnmkxj
	 FiaypoxAME1WgU1cCkedFs9as5Q+QhO+7Qan2vtPAxci+AP4CzGr3ldrMa+XjWi4O6ORE
	 4cCJSSuDUNC+ntmQiAWbth1VnWPW42Aezck8WaNijMF99iiQJMVBf+RJf4jVQW20fP5Xj
	 OjtkXW8QioUtAkW8XIH538hd2IV2NODatfvbqYgloDVml9BttMrNQyjmBYD1shjNRM/7i
	 /a7qCNaXz9LiAOpBj3hxvh4MKUHVOB1sUeqmt8hNJOBemQJneAZJ4v4Pnlsa71WX+8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797626913;
	bh=R1kgHnyVWHwi7PvDXtwS4TRS1G3xp+lDc2Gy0yH5nPU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Mu/ekO/l4nnT3wq74cP8f3sN+B2pCSEh/snZXsDVfnJ0qoxovmzJkk9IJHpV5Bq36
	 9eKUN77LMlH0okufRD62HFPqYS3o4K5z4BeWqf9eFq0lWC4Qbpd7elE/6YRERE1nJh
	 H8eYaUKSuEHql/8aMIGZV2WwMRYpLn7LDkodQ6y7uhmMGWYnQPzblJIxgl9wcy5rdJ
	 rrChiDrEPcNFRYkL1sJvjUbE/B8E1HlE5b9JwgonEAVYlo58MiFBHUwGepnxSKLzG3
	 nMJ31wKsTq8XTwFImcV6J0mikDtP2E4V1xCotxGgKFj0evmfdaP78kkwE184faKXkO
	 0cuzZLmTMB1oA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2571560AC8;
	Fri, 18 Dec 2026 20:48:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 88082D62
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7A61282351
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k-3LFgQ9xFKe for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 20:48:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5903582349
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.177
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.177;
 helo=smtpcmd15177.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=G+zSs9aa
Received: from smtpcmd15177.aruba.it (smtpcmd15177.aruba.it [62.149.156.177])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5903582349
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:27 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id eesKxje3r75O9eesLxeKNi; Fri, 18 Dec 2026 21:48:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797626905; bh=TVv8AdIbzyt4lB2sKLc2JTAj6HcjxAefNjkCmwM12NE=;
 h=From:To:Subject:Date:MIME-Version;
 b=G+zSs9aazUocLW6HPUBijdLrTr1CetaW8GmedX4llcxPKLRRRA+rogU+k93oQ2cWa
 yGyK6YJKv6FQGDsM+2Dfj4Npu8OuzoMih92rjXGAbC6XH1mee1NBj+BmFx4ZXWCCSd
 dQWKJZfkSHyvZFGpjCYEVqfmKd5rtczNpSBo5wcENbB5u4elPl+ovB/U1/37w6TPQn
 9zfHYoxqxNqo7859qcUGUqpYYt+yrYNAxDNFmvnHHkJgEH/ykhkig4Os5jWy//zimU
 aIsCBRpkhuUHkXKnAF8LJn+n1TgYjTscWPPaZJ3AArFKK+9+Z0kFKU/SRK6y93mhUr
 sDr/9Lz4KafJw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 18 Dec 2026 21:48:20 +0100
Message-ID: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAoyES5p1i98t84DdkODRQWVRABlxRgRoGXilc72MU0p8DDTUbVImFAwwXkjaXZW3QBl4IDUqPVwn1jv/UrcR3KQRaIiU9F65jtGJvoq1yAJt0e1fa8f
 oDN3sfSouMLYc+E69TdI2dH78vtsLBpGPeZJIRry8MUebm46xa9HmNaEVeovhcCUop9vo2QzzMzz62bg/YauVVPKGYz+uT1VYpYuIHMURn2cEc6QvWrNZeqD
 MIihHOCnTKpFQY5TJUkUXv2ggrTBWRwX7I6GCP22Ra0=
Subject: [Buildroot] [PATCH 0/4] package/{libnvme,nvme}: bump to 1.17/2.17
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series bumps libnvme to 1.17 and nvme-cli to 2.17, released
together on 2026-12-18. nvme-cli 2.17 requires libnvme >= 1.17, so the
libnvme bump comes first.

nvme-cli 2.16 added util/table.c, which uses reallocarray() and so
breaks linking with glibc < 2.26 (e.g. bootlin-aarch64-glibc-old). The
nvme bump carries a backport of the upstream fallback, which only went
to master and not to the 2.x branch.

The series also adds me to DEVELOPERS for package/nvme (I already have
package/libnvme) and fixes the nvme license to GPL-2.0-only, as
declared by upstream.

Build-tested with utils/test-pkg (default toolchain set) with nvme,
python3, openssl, json-c and keyutils enabled: 4 OK, 2 skipped (no
MMU / static).

Giulio Benetti (4):
  package/libnvme: bump to version 1.17
  package/nvme: bump to version 2.17
  DEVELOPERS: add Giulio Benetti for package/nvme
  package/nvme: fix license to GPL-2.0-only

 DEVELOPERS                                    |  1 +
 package/libnvme/libnvme.hash                  |  2 +-
 package/libnvme/libnvme.mk                    |  2 +-
 ...fallback-reallocarray-implementation.patch | 74 +++++++++++++++++++
 package/nvme/nvme.hash                        |  2 +-
 package/nvme/nvme.mk                          |  4 +-
 6 files changed, 80 insertions(+), 5 deletions(-)
 create mode 100644 package/nvme/0001-table-add-fallback-reallocarray-implementation.patch

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

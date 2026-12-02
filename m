Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC194606A32F
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 20:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lvpPW7WE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=ZEVeBgl7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C72F84EF96;
	Wed,  2 Dec 2026 20:57:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EYmSut1ZJKkC; Wed,  2 Dec 2026 20:57:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CB8650C29
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796245031;
	b=Smhm39K3Auwcl4SqjNaRP5xQYOgChsojw3fVHVZo4h8gHH8ZxmunXi3dmZD1VSPBEVLL
	 ZgRJp6ZIX2ETOOU8Dt/fg8IV/oAlSH3oTPJh8QnplUr16PY7J64IjG1iCJeqQojPrS5ol
	 zzoFWHi/W/fE5hvdRKG1eozzZASdFO0Om1/pNhfZLOcC4CllbgvfTrwUSTZkWlN1948jI
	 aGox9GtWb3LwwtFl0Yc02LyJ+U7kGlXfSERULEmrHhCXCuGsr4Lw79Flr1MyivOR/BXIR
	 umG4mrfOo5KVc7eGJhCWjSxQPdBC/lPsbxL8GolaeP4Bd7y6FMyjL5n4nLjUgMyyBOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796245031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NOWjLfa9XQgbmpM/8MiqHRlu9eC482RX1uNUd5o3/u4=;
	b=qqqYFmpjE0SxgmCN4bWHV8Orcr+0FlVG1hMFAP+gi0BXSljV1O+AN1o6KDgMu0Smr2It
	 5I2N0NZhjZzNMlO9vt/IF/mZiAf+JEHyBVKxBe0LoN2XGN9+e6llttyBufxYLztpTrzmB
	 QJDCojgbEF6IlbE5/9BfTwKUru5ZlZo2yCvC/QZwZ0EynDpLCnbIVmU95j3QxbnXp6m2M
	 SVPmo7D5aDQRWPnDgl2GlPNwHiMaa4AxRsaQEitQSpqn708hDTrPZdOimkN4WTbTa8ebr
	 no6DsG3xc6WlejdcMiVuOpfUl6NmtuywBazOmlujTZkKf+Sa1HJmSzl7TYpt+KehXZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796245031;
	bh=NOWjLfa9XQgbmpM/8MiqHRlu9eC482RX1uNUd5o3/u4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lvpPW7WElqlzPjVZQrjAkdvNq4bYmfXoy8lJf4YINRq2VAgcmv1FHD/VxXEw8UVzW
	 EjyJGI+mefzkEsfFCkWE6wgPc5i1iAb3zQ2zDLB0m7aD777/wZwXUHzhd6Ryuq78vM
	 i9H9tcuKBMDKuAe8jBNaKkEqenz9mlj8DXAe/edlyUh/zG275DEoc0aQTdOOQ06WtA
	 k2HFqERG0hpycxW2yZgDXKmjo8q0Y8pwr77ElvSAB9TZwe23Mga2EHj2rayI6PR/vq
	 dpm7HBm9CeDWHgPUfWsNePDPEh2Vb6uhyHyxRunckgjx5A3+PuNrqcUrXOIz6u8swP
	 kpe2zr9XqtKOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CB8650C29;
	Wed,  2 Dec 2026 20:57:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E116158
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:57:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 53EEE6FE29
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:57:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0gYmc35LxqTW for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 20:57:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C5AB16F6CC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=ZEVeBgl7
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C5AB16F6CC
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:57:07 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=ZEVeBgl7XsmbAvmWuV1PhdjMlQYTeNOjcE0z2x8jpleJd86qnqwLxP/STWcfl2zJ7YukZKoyfIHgSfU8PHKNSGN1M8jfLi2EBqVW6HCQGpzc93AlH2TM3xhbo9vYBBdEyYebhrfDUFMceDojNq8PhN2uM6/OOjOmwEq9Cq7hO1jD10pVMnca4rOXVDnbS9vH7UUCvvN3KQpxU8qW3IVXq9S91uPuFVl07iJSa7A53nVj7w7NLDaRvvTmTvvtba93thPUJHpD2cITi73LPx7wpwe7OdBSJ2sNI8BwhmrHtHgb+ou1Ay/SOG1hAF+qj1gU72BnRyMO853Ld3Z06fi7jA==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=XzYZyhnzB0R8nyq7ZpCmT1H6+BBPK6aNcKr9KZZXG84=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -2077397774; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 20:57:04 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xYrNu-00000005W5C-46BU;
 Wed, 02 Dec 2026 21:57:02 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Fiona Klute via buildroot <buildroot@buildroot.org>
Cc: Fiona Klute <fiona.klute@gmx.de>,  James Hilliard
 <james.hilliard1@gmail.com>,  Marcus Hoffmann <buildroot@bubu1.eu>,
 Romain Naour <romain.naour@gmail.com>
In-Reply-To: <20261202183837.367456-1-fiona.klute@gmx.de> (Fiona Klute via
 buildroot's message of "Wed, 2 Dec 2026 19:38:37 +0100")
References: <20261202183837.367456-1-fiona.klute@gmx.de>
Date: Wed, 02 Dec 2026 21:57:02 +0100
Message-ID: <87pkvjv1sx.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/python-tpm2-pytss: remove
 obsolete select for python-pyyaml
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Fiona" == Fiona Klute via buildroot <buildroot@buildroot.org> writes:

 > From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
 > The dependency on pyyaml was removed in 3.0.0, see (first commit
 > removed the declared dependency, the second a left-over import in
 > src/tpm2_pytss/encoding.py):
 > https://github.com/tpm2-software/tpm2-pytss/commit/66acdbd76abbb666f7d9f80b63dbaca96002eb31
 > https://github.com/tpm2-software/tpm2-pytss/commit/7c6b0ee2956ada3315207a3efe66cfe5831e8d9c

 > Fixes: ef347d2bd156e7b6cdd984dd7b3d888cf78f8e5a ("package/python-tpm2-pytss: bump to version 3.0.0")

 > Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

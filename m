Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC47606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 09:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cXGoMsYH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NmjQi+nP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D36B040B1C;
	Sun, 20 Dec 2026 09:52:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tYyuhecYDMZk; Sun, 20 Dec 2026 09:52:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 478DE40AB2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797760339;
	b=tCapuPkOZ7k60lhu4dZTResLaeHkr07GxJ/RFGk/X+cyjktKWUKFzVWvWzd5BJSAKKHo
	 a5Hn970h/Os6XcaoVdAd7ikBM558LPazVNIg2R3NRyGy7tiLbtLFPdHkBsqp0Gf3lmxrf
	 42qelTMHW3LdrAHWSYY4FytFKo14z0btM8OCO2lt56puVLgK0kVcpAX0UMvE0sEpME5lR
	 WEEpdjj7jzauqKHki6YeG+o9YAzyLEelt3kqIqXUlyw1URAuqQIc3Aiph8EKMlP74T13g
	 y5lOoWd4icH14mI/eNfex03AatcRCLma8VCnr4aKw/Dt1b5x/03uvuJCGILLpOuM4rw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797760339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8KMfiIqRpHSVtXw8mkXRwucsOHiSCdh0C2+1+xS9PAk=;
	b=MxXn2czbnngFytx8eXDtmZLudG7eHaGm4Uvgd47MN735wsTvxI3Y2eM2wqofrqNkigaM
	 YIGjzQqXHybovoJ7p+JgKDv/VSGcBat6eir2ihg6h0I8jF1t9Re99eF7KkrCjwSewNZ6S
	 oTwSY1IM75hUMfMfRA8AyDxJrrz29EWYCzPcG326xmzw1T6z0em2A3YPLs1EvAtou2OSI
	 88SHtbavtG+/4fi9gvhwCZp+h3gTOsyXg7PDUBBl/dGv7w1Z4A0I/mUWdDqLcqa7QMcch
	 dqce7mJb/ty6+ykB18L/DKTNnHToolrFzqwZUywbvL5EBFCcKLP0ABhos0yi/Z/Tlgg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NmjQi+nP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797760339;
	bh=8KMfiIqRpHSVtXw8mkXRwucsOHiSCdh0C2+1+xS9PAk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cXGoMsYHcTMQEQLwJNgfOkMqNEO/AMzRe5OEFqIaC9C549XN2p+7xqZ+LVWiIWp0d
	 UfHsZ9JgqTufE+O567n+Grpoxk5d2lafigdRzzT7lYU+VvC8OAxQ27ayUGxqGps/Zq
	 GXGEg4JKefByxilAHuIr18iqSLMt5vVoWvvuDLft8Rx9h/TCgbH3m3J7nrjE0YWjEY
	 xEMpEq4NOSLh2Ux5Dyu5KTxIE+f9XxUn3opNJJ2CKdtAxaspeiCBtab19e2NfYr2ry
	 BgoB8oFb+ZxjQuGge3R658TpvK2D9JTprPVEzXg5g035OOwqTaFolpVtM+cEDudiWL
	 jA96UUZK+DUJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 478DE40AB2;
	Sun, 20 Dec 2026 09:52:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 07C2DD32
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 09:52:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E186940AB2
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 09:52:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EbNuZDpV-sQ6 for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 09:52:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A21D540A95
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=NmjQi+nP
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A21D540A95
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 09:52:14 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fDaNxgdrLtleFfDaNx74iS; Sun, 20 Dec 2026 10:52:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797760331; bh=eavlpONIKt4/JHigovGSU1q7BFAUOwYyiAA4cxeC+Xs=;
 h=From:To:Subject:Date:MIME-Version;
 b=NmjQi+nPUaAaOuFU1VdJlZQtkoyyNYke/Y1QHESj5acO97Xrd+dF0wWfrI0BBbEA2
 OMdKbc8BucKDtvD3g52yoOxieiAP+NZ8to/FOdJ8oxp3/5fKGiC6m0OpDrbzcCOqF1
 +/82fGMdjjldcxJ76ApbtzUwW3rFCR59Nq90mfhgvI6c0ghSSQcsu6tZdf2ydt5iur
 XQ24evUU5xt/kB1B6yIitAihKXsiDV7x5iclGbFrOsOdQcquz2pyDOu8zXjsORLnCi
 DvbOnRgGJ47qk/4JLoUKcKhrjY8Yy6fwQmWIpgjsVD+Y9TtybnlwnR/Tl+wdPxngwZ
 AvxciYfrxGmtQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Julien Olivain <ju.o@free.fr>
Date: Sun, 20 Dec 2026 10:52:11 +0100
Message-ID: <20261220095211.678163-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <d76ee9cc1917d10de3d6c54238f1aaba83e8b693.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
 <d76ee9cc1917d10de3d6c54238f1aaba83e8b693.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGrxg7V7GrOoxFCMyMz30zWpWX7gHge7m3xBePlxfh2RdetYM1Qh4MTzoZOvrWbMpmxBN2XRrPKRgSSsAybSYvmY2jpFmT6SkD55AaLch1LEZk02xfrX
 vXG9+gSWxmLOU4LBuoDCpl83qqoLewbR7I7X8Wj9Sgv38tAB426iJAGTVgHEa+o2rZhTmQLsX8V6LMW8VCQcBhzHnlgvV+5IzY3A0TnnleJ8Ckv3XvIpcQ25
 NHrPfFmJBU11dDU6bfKC+w==
Subject: Re: [Buildroot] [PATCH v3 04/15] package/oath-toolkit: fix build
 with static libraries and linux-pam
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

Hi all,

On 19/12/26 00:02, Giulio Benetti wrote:
> Add a patch to drop the support for static PAM modules.

Please don't apply this patch for now. The oath-toolkit maintainer
pointed out that Linux-PAM isn't the only PAM implementation, so I've
changed the upstream pull request to keep the static code and only use
it if configure finds struct pam_module:
https://codeberg.org/oath-toolkit/oath-toolkit/pulls/124

I'll send a new version of this patch once that is settled, and I'm
marking this one as Superseded in Patchwork. The other patches of the
series don't depend on it.

Best regards
-- 
Giulio Benetti
Benetti Engineering
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

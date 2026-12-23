Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8958606A339
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hjhXS1ES;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Gm0H8zh5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B71EF605F7;
	Wed, 23 Dec 2026 11:10:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u66LoIzO47cL; Wed, 23 Dec 2026 11:10:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E284160AE1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024249;
	b=q4uQ8X395gIe6Pbg1k6Zsz7wu4XrVU6HKCOV2IWLciQUiLE5bxcoN8LDDHFBX8fFF1HE
	 mnHJSrSnKhYAL2rBLkhrWytx6sihEBFR1sK2oIstAgYpCFosNldUggU5GbJB+M8yCQwHc
	 dd2p12mQ/5+enWHgDR/M8Du2xEOJh2dQCinKZk4gVHIs2o9mGHfheVdLELRGfdcnw8N8h
	 UlpF8GQI9/xpcJz0c+nWCZNmpxboET/CYDGRQ9spiLmQ9UYQkfxpW6X6sgoe1BbRbzX7B
	 mZDmz7wV/62elpLTdpvORxtHf5uiGrwM+bNyqz4i7ls/Dl+AZGM7LNkZAeYeyxkzwow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024249;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=UftdCnA3dcBBmRUy7AMSIbMk5G5HI/LqThuXlgBn+e0=;
	b=g+tR0/oGr18oY7s50VlYUG0jyWK7fxZj2ShjU/jvGNhMXh8RhFP8zZeVWD9D74GBgN+S
	 7kewUJk74vbo8TFtikjX3pzG0PDqyEJflX2CoKXJq90I2LKJCT6bAdk7N7Ca4OrOFJwpu
	 Kw6otYD2OvYwxVaYc20mOHp+ldwEqF6XKEfgi1ugvYI8tHalqIMyFrKX2PGESiwVB9U9x
	 L2xPCuQtOk7BwtkwWjz2ItzLXWc1rqmNp1LTq76SaskFv3LeNAwtSgflugRYUhCmYsV2b
	 tzAmCojN4XEJoMRewWf1M3rbs78gHcZteuTZ/Vp2csCSssGDjhV6SA29Q3GLfh8Mk7w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024249;
	bh=UftdCnA3dcBBmRUy7AMSIbMk5G5HI/LqThuXlgBn+e0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hjhXS1ES00xQhaCMBnSdiknFHCMBlkEGStCQDr5KY4cI2YZMe5vtT+6jkzVr9rUc/
	 g1vlnCzemMwtCIt02KxyIJli37Ul0caPcDKozobpDDHzHG0PVg9rtaMtpjm3+iNdJt
	 banA6kZR9kOq7J1V5ZR3/jUDVqvaeNe8MY1I3XFfqvrf1HCIAdhwt0wTUohC+uwE04
	 alLVp9SRsXo2BGQsLYoUhnnlNDVVJE4iQj1Kd2X74fBf71AuJ+RUpZWu0dVlZTAXgm
	 A8ZoxOdOrzo3rfVVHbdCaMkGBdbuTny3anoOFZGQB96+slxfoPBPeMB2kEcl7hyjua
	 CSsXNMmSjsfAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E284160AE1;
	Wed, 23 Dec 2026 11:10:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DFE3075
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D1A0A40B2D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ihNHzenWnhal for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 05EED40357
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Gm0H8zh5
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 05EED40357
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKF3x6GUG6VShgKF3xiMS5; Wed, 23 Dec 2026 12:10:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024245; bh=H4APGaXtY0P5lSidBs/3nMwikSpRctOyayFkXyMTKX4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Gm0H8zh5AlgcZfeel4NUstOeMHuo3J2T7ih4NXUIlD4NESk4YheytBwl4QX7TTUad
 6yve0uRiK0e78BsvcRmhRM6N9t/pPQrJOp2K5eniXY69vK52ik75WaOjkXS2eW7o7O
 AssoFdU5VGB8EH49/8NdS8gS95t02zRsvRxeuIthSd+tQPz0K2MjVFKVh0V/7BrSMy
 vfS68BJ+tUCSXZ3fQ6KUoXkzbJiIBoolYrCP7lhorXRf3NpuZzIJPKJ48ssJi6Kmx+
 i2JTeORi/nmtMzCgtFQZTKS9XhpyWan3Kp0w/h5ugzapRIlI0kva0RMSGickFHPnmg
 /me42RA8v9qZw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:10:45 +0100
Message-ID: <20261223111045.1770444-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260624140645.185318-15-thomas.perale@mind.be>
References: <20260624140645.185318-1-thomas.perale@mind.be>
 <20260624140645.185318-15-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCoVqfDaJqeTrMGCaVjYEn5JC/cYEMpe04jN4uj1QgaRedgJD/4nAIAZENBV1K9X7ISHkfjGAw3fOHt8XlHq9jxcmTRhdMbSI9oVlMpRkcKGj5lNgeAV
 VmgNxxMKEUmFmbfhTimsOsGOEV56oYZnz3nSxg/ULGycg7AfAHFqnBPIUWWjTKahxTzXShxfEfDduoKhTEc9ZEM3xxxhIoMelzSzEe8K0l51IzucPck8SANX
 uLyYlQx3E1WY8lUHQyLqnBBXCnBkT6ZNXR/F30lPfQNTPgSvPZ1SO/qkWuzT4TCQlGrIEfULkmN+IXULzWCWNg==
Subject: Re: [Buildroot] [RFC PATCH 14/14] package/clamav: add vulnerability
 details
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +CLAMAV_CVE-2016-1405_STATUS = not-affected-vulnerable-code-not-present
> +CLAMAV_CVE-2016-1405_DETAIL = affects only Cisco devices

I checked clamav-show-info. The existing ignore entry is unchanged and
the Cisco-specific explanation from the comment is now included in the
exported detail.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
